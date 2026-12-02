"""
Experiment 2 -- Equation (4) accuracy (paper Section 5, Eq. 4; Section 8.2 worked example)
Experiment 3 -- Table 2 reproduction (heuristic TimeOptHeur vs brute-force optimum), under
                (a) the paper's Equation (4)  and  (b) the EXACT expected scan count of RangeEval-Opt.

"Exact" = enumerate all 6C queries {<,<=,>,>=,=,!=} x {0..C-1}, run RangeEval-Opt's bitmap-selection
rules (bmlib.query_costs with unit bitmap cost), average.
"""
import itertools, json, math
import numpy as np
import bmlib as m


def tight_multisets(C, nmax=6):
    res = []

    def rec(prefix, prod, maxb):
        if prod >= C:
            if all(not (b > 2 and prod // b * (b - 1) >= C) for b in prefix):
                res.append(tuple(prefix))
            return
        if len(prefix) >= nmax:
            return
        for b in range(min(maxb, C), 1, -1):
            rec(prefix + [b], prod * b, b)

    rec([], 1, C)
    return res


def exact_scans(base, C, V=None):
    V = np.arange(C) if V is None else V
    unit = [np.ones(b - 1 if b > 2 else 1) for b in reversed(base)]
    le, eq = m.query_costs(list(base), 'R', unit, V)
    return (2 / 3) * le.mean() + (1 / 3) * eq.mean()


# ---------------- Experiment 2 ----------------
def exp2(C=1000):
    """Eq.(4) vs exact for (a) all 'tight' indexes and (b) every seed index FindSmallestN produces."""
    rows = []
    for ms in tight_multisets(C, nmax=5):
        base = sorted(ms)[:-1] + [max(ms)]            # largest component last (= b_1), Thm 6.1 ordering
        prod = int(np.prod(base))
        rows.append(dict(kind='tight', base=base, ratio=prod / C, eq4=m.eq4_time(base),
                         exact=exact_scans(base, C), space=m.space_range(base)))
    for M in range(int(math.ceil(math.log2(C))), C - 1):
        n, I = find_smallest_n(M, C)
        prod = int(np.prod(I))
        rows.append(dict(kind='seed', M=M, base=I, ratio=prod / C, eq4=m.eq4_time(I),
                         exact=exact_scans(I, C), space=m.space_range(I)))
    return rows


# ---------------- Experiment 3 ----------------
def find_smallest_n(M, C):
    n = 0
    while True:
        n += 1
        b = (M + n) // n
        r = (M + n) % n
        if (b + 1) ** r * b ** (n - r) >= C:
            return n, [b] * (n - r) + [b + 1] * r


def refine(base, C):
    n = len(base)
    seq = sorted(base)
    prod = float(np.prod(seq))
    out = []
    for i in range(n, 1, -1):
        bp = seq.pop(0)
        if bp > 2 and seq:
            bq = seq[0]
            disc = (bp + bq) ** 2 - 4 * bp * bq * C / prod
            d = math.floor((bp - bq + math.sqrt(disc)) / 2) if disc >= 0 else 0
            if 0 < d <= bp - 2:
                prod = prod * (bp - d) * (bq + d) / (bp * bq)
                bp -= d
                seq[0] = bq + d
                seq.sort()
        out.append(bp)
    b1 = math.ceil(C / float(np.prod(out)) - 1e-12)
    return out + [b1]


def time_opt(C, n):
    return [2] * (n - 1) + [math.ceil(C / 2 ** (n - 1))]


def heuristic(M, C):
    n, I = find_smallest_n(M, C)
    t = time_opt(C, n)
    if m.space_range(t) <= M:
        return t
    return refine(I, C)


def exp3(C, exact=False, perm_limit=4):
    cost = (lambda b: exact_scans(b, C)) if exact else m.eq4_time
    ms = tight_multisets(C, nmax=8 if not exact else 6)
    cands = []
    for t in ms:
        if exact:
            perms = set(itertools.permutations(t)) if len(t) <= perm_limit else {tuple(sorted(t)[:-1]) + (max(t),)}
        else:
            perms = {tuple(sorted(t)[:-1]) + (max(t),)}
        for p in perms:
            cands.append((m.space_range(p), cost(list(p)), p))
    cands.sort(key=lambda x: x[0])
    # prefix-min over space
    pm, best = [], float('inf')
    for s, t, p in cands:
        best = min(best, t)
        pm.append((s, best))
    sp = np.array([s for s, _ in pm])
    bt = np.array([b for _, b in pm])
    Mmin = int(sp.min())
    ok = tot = 0
    maxdiff, worst = 0.0, None
    diffs = []
    for M in range(Mmin, C - 1):
        idx = np.searchsorted(sp, M, side='right') - 1
        opt = bt[idx]
        H = heuristic(M, C)
        h = cost(H)
        tot += 1
        if h <= opt + 1e-9:
            ok += 1
        else:
            diffs.append(h - opt)
            if h - opt > maxdiff:
                maxdiff, worst = h - opt, (M, H)
    return dict(C=C, exact=exact, pct_optimal=100.0 * ok / tot, maxdiff=maxdiff, worst=worst, n_M=tot)


if __name__ == '__main__':
    out = {}
    print('Experiment 2: Eq.(4) vs exact, C=1000 and C=100')
    out['exp2'] = {}
    for C in (100, 1000):
        rows = exp2(C)
        out['exp2'][C] = rows
        err = np.array([abs(r['eq4'] - r['exact']) for r in rows])
        ratio = np.array([r['ratio'] for r in rows])
        def mx(mask): return err[mask].max() if mask.any() else float('nan')
        print(' C=%d: %d indexes; max |err| = %.3f scans; product<=1.05C: max err %.4f (n=%d); '
              'product>=3C: max err %.3f (n=%d); seeds with product>=3C: %d' % (
              C, len(rows), err.max(), mx(ratio <= 1.05), int((ratio <= 1.05).sum()),
              mx(ratio >= 3), int((ratio >= 3).sum()), sum(1 for r in rows if r['kind']=='seed' and r['ratio']>=3)))
    # worked example (Section 8.2)
    ex = {}
    for b in ([21, 21, 22], [2, 10, 50]):
        ex[str(b)] = dict(eq4=m.eq4_time(b), exact=exact_scans(b, 1000), space=m.space_range(b))
    print(' worked example:', ex)
    out['worked_example'] = ex
    print('Experiment 3: Table 2 reproduction')
    out['exp3'] = []
    paper = {50: (97.9, 0.11), 500: (98.8, 0.21), 1000: (98.8, 0.25), 2000: (99.1, 0.28)}
    for C in (50, 500, 1000, 2000):
        r = exp3(C, exact=False)
        r['paper_pct'], r['paper_maxdiff'] = paper[C]
        out['exp3'].append(r)
        print(' [paper Eq.4] C=%d heuristic optimal %.1f%% (paper %.1f%%), max diff %.3f (paper %.2f)' % (
            C, r['pct_optimal'], paper[C][0], r['maxdiff'], paper[C][1]), flush=True)
    for C in (50, 500):
        r = exp3(C, exact=True)
        out['exp3'].append(r)
        print(' [EXACT cost] C=%d heuristic optimal %.1f%%, max diff %.3f, worst %s' % (
            C, r['pct_optimal'], r['maxdiff'], r['worst']), flush=True)
    json.dump(out, open('../results/exp2_results.json', 'w'), indent=1, default=str)
