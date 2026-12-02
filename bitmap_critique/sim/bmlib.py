"""
bmlib.py -- shared code for reproducing / stress-testing
Chan & Ioannidis, "Bitmap Index Design and Evaluation", SIGMOD 1998.

Everything here is a from-scratch re-implementation:
  * exact WAH (Word-Aligned Hybrid, Wu et al.) compressed-size computation
  * multi-component bitmap index construction (equality / range encoding)
  * query I/O cost under three cost models:
        'scans'   : number of bitmaps scanned            (the paper's time metric)
        'raw'     : words read, bitmaps uncompressed      (= scans * N/32)
        'wah'     : words read, bitmaps WAH-compressed    (Wu/Stockinger/Shoshani metric)
  * the paper's closed-form Equation (3)/(4), Theorem 6.1/7.1, RefineIndex etc.
"""
import math
import numpy as np

W = 31  # WAH group size for 32-bit words


# ----------------------------------------------------------------------------
# WAH compressed size (in 32-bit words) of a single bitmap
# ----------------------------------------------------------------------------
def wah_words(bits):
    """bits: 1-D bool/uint8 array. Returns #32-bit words of the WAH encoding
    (literal words + fill words + 2 words for the active/tail word, as in Wu et al.)."""
    n = bits.shape[0]
    pad = (-n) % W
    if pad:
        bits = np.concatenate([bits, np.zeros(pad, dtype=bits.dtype)])
    g = bits.reshape(-1, W).sum(axis=1, dtype=np.int32)
    typ = np.full(g.shape, 2, dtype=np.int8)      # 2 = literal group
    typ[g == 0] = 0                                # 0-fill group
    typ[g == W] = 1                                # 1-fill group
    lit = int((typ == 2).sum())
    fill = typ != 2
    start = fill.copy()
    start[1:] &= (typ[1:] != typ[:-1])             # a fill word per maximal run
    return lit + int(start.sum()) + 2


# ----------------------------------------------------------------------------
# value decomposition  (paper Section 2, "Attribute Value Decomposition")
# base is written <b_n,...,b_1>; returned digit arrays are ordered [d_1 .. d_n]
# ----------------------------------------------------------------------------
def digits_of(values, base):
    v = values.copy()
    out = []
    for b in reversed(base):
        out.append(v % b)
        v = v // b
    return out


def stored_bitmaps(d, b, enc):
    """generator over the stored bitmaps of one component (bool arrays)."""
    if b == 2:                       # B^1 == NOT B^0 for both encodings -> store one
        yield (d == 0)
    elif enc == 'E':
        for x in range(b):
            yield (d == x)
    elif enc == 'R':                 # range encoding: B^x = (digit <= x), x=0..b-2
        for x in range(b - 1):
            yield (d <= x)
    else:
        raise ValueError(enc)


def build_sizes(values, base, enc):
    """WAH size (words) of every stored bitmap.
    sizes[i] <-> component i+1 (i=0 is the least significant component)."""
    sizes = []
    for d, b in zip(digits_of(values, base), reversed(base)):
        sizes.append(np.array([wah_words(s) for s in stored_bitmaps(d, b, enc)], dtype=np.float64))
    return sizes


# ----------------------------------------------------------------------------
# Query cost model.  'sizes' = cost of reading each stored bitmap (1.0 => paper's scan metric)
# Algorithms:  range-encoded    -> RangeEval-Opt (paper Fig. 6);
#              equality-encoded -> standard digit-wise evaluation (equality chain + "less-than" ORs,
#                                  choosing the cheaper of direct / complement per component).
# Query space = paper Section 4: {<,<=,>,>=,=,!=} x {0..C-1}: 4/6 range ops, 2/6 equality ops.
# ----------------------------------------------------------------------------
def query_costs(base, enc, sizes, V):
    bs = list(reversed(base))                       # bs[0] = b_1
    n = len(bs)
    d = digits_of(V, base)
    cost_le = np.zeros(len(V))
    cost_eq = np.zeros(len(V))
    if enc == 'R':
        def rs(i, x):                                # size of B_i^x
            return sizes[i][np.clip(x, 0, len(sizes[i]) - 1)]
        for i in range(n):
            b, di = bs[i], d[i]
            if i == 0:
                cost_le += np.where(di < b - 1, rs(0, di), 0.0)
            else:
                cost_le += np.where(di != b - 1, rs(i, di), 0.0) + np.where(di != 0, rs(i, di - 1), 0.0)
            cost_eq += np.where(di == 0, rs(i, 0),
                                np.where(di == b - 1, rs(i, b - 2), rs(i, di) + rs(i, di - 1)))
    else:  # equality encoding
        for i in range(n):
            b, di = bs[i], d[i]
            full = sizes[i] if b > 2 else np.array([sizes[i][0], sizes[i][0]])
            es = full[di]
            cost_eq += es
            cost_le += es
            cum = np.concatenate([[0.0], np.cumsum(full)])
            direct = cum[di]                          # OR of bitmaps x < d_i
            comp = cum[b] - cum[di + 1]               # OR of bitmaps x > d_i, then NOT
            cost_le += np.minimum(direct, comp)
    return cost_le, cost_eq


def avg_query_cost(base, enc, sizes, V):
    le, eq = query_costs(base, enc, sizes, V)
    return (2.0 / 3.0) * le.mean() + (1.0 / 3.0) * eq.mean()


# ----------------------------------------------------------------------------
# the paper's closed forms
# ----------------------------------------------------------------------------
def space_range(base):
    return sum(b - 1 for b in base)


def eq4_time(base):
    """Equation (4): expected #bitmap scans, range-encoded, base <b_n..b_1> (b_1 = last element)."""
    n = len(base)
    b1 = base[-1]
    return 2.0 * (n - sum(1.0 / b for b in base) + (1.0 / 3.0) * (1.0 / b1 - 1.0))


def knee_base(C):
    """Theorem 7.1 : most time-efficient 2-component space-optimal base."""
    b1 = math.ceil(math.sqrt(C))
    b2 = math.ceil(C / b1)
    delta = max(0, math.floor((b2 - b1 + math.sqrt((b2 + b1) ** 2 - 4 * C)) / 2))
    return [b2 - delta, b1 + delta]


def spaceopt_base(C, n):
    """Theorem 6.1(1): n-component space-optimal base <b-1,..,b-1,b,..,b>."""
    b = math.ceil(C ** (1.0 / n) - 1e-12)
    for r in range(1, n + 1):
        if b ** r * (b - 1) ** (n - r) >= C:
            return [b - 1] * (n - r) + [b] * r


def timeopt_base(C, n):
    """Theorem 6.1(3)."""
    return [2] * (n - 1) + [math.ceil(C / 2 ** (n - 1))]


# ----------------------------------------------------------------------------
# Pareto set and the paper's "knee" definition (Section 7)
# ----------------------------------------------------------------------------
def pareto(points):
    """points: list of (space,time,label). returns Pareto-optimal subset sorted by space."""
    pts = sorted(points, key=lambda p: (p[0], p[1]))
    out, best_t = [], float('inf')
    for p in pts:
        if p[1] < best_t - 1e-12:
            out.append(p)
            best_t = p[1]
    return out


def knee_of(frontier):
    """Paper's definition: I_k in {LG>1, RG<1} maximizing LG/RG,
    gradients normalised by F = Space(I_p)/Time(I_1)."""
    S = frontier
    if len(S) < 3:
        return None
    F = S[-1][0] / S[0][1]
    best, arg = -1, None
    for j in range(1, len(S) - 1):
        LG = (S[j - 1][1] - S[j][1]) / (S[j][0] - S[j - 1][0]) * F
        RG = (S[j][1] - S[j + 1][1]) / (S[j + 1][0] - S[j][0]) * F
        if LG > 1 and RG < 1 and RG > 0 and LG / RG > best:
            best, arg = LG / RG, S[j]
    return arg


# ----------------------------------------------------------------------------
# Two-sided range queries  lo <= A <= hi   (NOT in the paper's query space Q, but the usual BETWEEN)
# multi-component: evaluated as (A<=hi) AND NOT(A<=lo-1)  -> sum of two one-sided evaluations
#                  (an upper bound: ignores bitmaps shared between the two evaluations)
# one-component equality: read the cheaper of "inside the range" / "outside the range"
# ----------------------------------------------------------------------------
def avg_cost_2rq(base, enc, sizes, rng, k=3000, C=None):
    C = C if C is not None else int(np.prod(base))
    a = rng.integers(0, C, k)
    b = rng.integers(0, C, k)
    lo, hi = np.minimum(a, b), np.maximum(a, b)
    if len(base) == 1 and enc == 'E':
        s = sizes[0]
        cum = np.concatenate([[0.0], np.cumsum(s)])
        inside = cum[hi + 1] - cum[lo]
        outside = cum[-1] - inside
        return float(np.minimum(inside, outside).mean())
    c_hi, _ = query_costs(base, enc, sizes, hi)
    c_lo, _ = query_costs(base, enc, sizes, np.maximum(lo - 1, 0))
    c_lo = np.where(lo == 0, 0.0, c_lo)
    return float((c_hi + c_lo).mean())
