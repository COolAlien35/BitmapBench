"""
Experiment 1 -- Does the paper's space-time conclusion survive compression?

Tests (paper Sections 5, 7, 9):
  * Sec 5 : "range encoding gives a better space-time tradeoff than equality encoding in most cases"
  * Sec 7 : "the knee of the tradeoff is the most time-efficient 2-component space-optimal index"
  * Sec 9 : "gain from compression is marginal once an index is decomposed (n>=2)" / compare vs. decomposing

Part A  (exact simulation): N = 500k rows, C in {100, 1000, 10000}, uniform & Zipf(1) data.
         Every bitmap is materialised and its exact WAH size computed.
Part B  (analytic extension): closed-form WAH size m_r(d) (Wu et al., TODS 2006) validated against
         Part A, then extended to C up to 10^6, N = 10^7.

Usage:  python exp1_compressed_tradeoff.py            (runs everything, ~3-5 min)
"""
import json, math, sys, time
import numpy as np
import bmlib as m

N_SIM = 500_000
RAW_WORDS = lambda N: math.ceil(N / 32)


def designs(C):
    out = {}
    out['n1'] = [C]
    kb = m.knee_base(C)
    out['n2-knee'] = kb
    for f in (0.25, 0.5, 2, 4):
        b1 = max(2, int(round(math.sqrt(C) * f)))
        b2 = math.ceil(C / b1)
        if b1 >= 2 and b2 >= 2:
            out['n2-b1=%d' % b1] = [b2, b1]
    for n in (3, 4, 5):
        if C ** (1.0 / n) > 2:
            out['n%d-spaceopt' % n] = m.spaceopt_base(C, n)
    nb = math.ceil(math.log2(C))
    out['binary'] = [2] * nb
    # dedupe on base
    seen, res = set(), {}
    for k, v in out.items():
        t = tuple(v)
        if t not in seen:
            seen.add(t)
            res[k] = v
    return res


def make_data(C, N, dist, rng):
    if dist == 'uniform':
        return rng.integers(0, C, N)
    p = 1.0 / np.arange(1, C + 1)
    p /= p.sum()
    return rng.choice(C, size=N, p=p)


# ------------------------------- Part A -----------------------------------
def run_sim(C, dist, seed=7):
    rng = np.random.default_rng(seed)
    vals = make_data(C, N_SIM, dist, rng)
    V = np.arange(C) if C <= 2000 else np.unique(np.linspace(0, C - 1, 2000).astype(int))
    rows = []
    for name, base in designs(C).items():
        for enc in 'ER':
            if len(base) and base[0] == 2 and len(set(base)) == 1 and enc == 'E':
                continue  # binary: E == R, keep one
            t0 = time.time()
            sizes = m.build_sizes(vals, base, enc)
            nbm = sum(len(s) for s in sizes)
            unit = [np.ones_like(s) for s in sizes]
            raw = [np.full_like(s, RAW_WORDS(N_SIM)) for s in sizes]
            rows.append(dict(
                C=C, dist=dist, design=name, base=base, enc=('R' if name == 'binary' else enc), n=len(base),
                bitmaps=nbm,
                wah_words=float(sum(s.sum() for s in sizes)),
                raw_words=float(nbm * RAW_WORDS(N_SIM)),
                scans=float(m.avg_query_cost(base, enc, unit, V)),
                io_wah=float(m.avg_query_cost(base, enc, sizes, V)),
                io_raw=float(m.avg_query_cost(base, enc, raw, V)),
                N=N_SIM))
            print('  C=%-6d %-8s %-12s %s %-6s bm=%-6d size/N=%.3f io/N=%.4f (%.1fs)' % (
                C, dist, name, enc, str(base), nbm, rows[-1]['wah_words'] / N_SIM,
                rows[-1]['io_wah'] / N_SIM, time.time() - t0), flush=True)
    return rows


# ------------------------------- Part B -----------------------------------
def m_r(d, N):
    """expected WAH words of a random bitmap of density d (Wu et al.)."""
    w = 32
    d = np.clip(d, 0.0, 1.0)
    return N / (w - 1) * (1 - (1 - d) ** (2 * w - 2) - d ** (2 * w - 2)) + 2


def analytic_sizes(C, base, enc, N):
    """uniform data over 0..C-1: exact digit marginals, WAH size from m_r(density)."""
    vals = np.arange(C)
    sizes = []
    for d, b in zip(m.digits_of(vals, base), reversed(base)):
        cnt = np.bincount(d, minlength=b) / C
        if b == 2:
            s = m_r(cnt[:1], N)
        elif enc == 'E':
            s = m_r(cnt, N)
        else:
            s = m_r(np.cumsum(cnt)[:b - 1], N)
        sizes.append(np.asarray(s, dtype=np.float64))
    return sizes


def run_analytic(C, N, n_list=(1, 2, 3, 4)):
    V = np.arange(C) if C <= 4000 else np.unique(np.linspace(0, C - 1, 4000).astype(int))
    rows = []
    cand = {'n1': [C], 'n2-knee': m.knee_base(C)}
    for n in n_list:
        if n >= 3 and C ** (1.0 / n) > 2:
            cand['n%d-spaceopt' % n] = m.spaceopt_base(C, n)
    cand['binary'] = [2] * math.ceil(math.log2(C))
    seen = set()
    for name, base in cand.items():
        if tuple(base) in seen:
            continue
        seen.add(tuple(base))
        for enc in 'ER':
            if name == 'binary' and enc == 'E':
                continue
            s = analytic_sizes(C, base, enc, N)
            rows.append(dict(C=C, N=N, design=name, base=base, enc=('R' if name == 'binary' else enc),
                             n=len(base), wah_words=float(sum(x.sum() for x in s)),
                             io_wah=float(m.avg_query_cost(base, enc, s, V))))
    return rows


def main():
    out = {'sim': [], 'analytic': [], 'validation': []}
    for C in (100, 1000, 10000):
        for dist in ('uniform', 'zipf'):
            print('== simulating C=%d %s' % (C, dist), flush=True)
            out['sim'] += run_sim(C, dist)
    # validation: analytic (uniform) vs simulated (uniform)
    sims = [r for r in out['sim'] if r['dist'] == 'uniform']
    for r in sims:
        s = analytic_sizes(r['C'], r['base'], r['enc'] if r['design'] != 'binary' else 'R', r['N'])
        V = np.arange(r['C']) if r['C'] <= 2000 else np.unique(np.linspace(0, r['C'] - 1, 2000).astype(int))
        a_size = float(sum(x.sum() for x in s))
        a_io = float(m.avg_query_cost(r['base'], r['enc'], s, V))
        out['validation'].append(dict(C=r['C'], design=r['design'], enc=r['enc'], sim_size=r['wah_words'],
                                      ana_size=a_size, sim_io=r['io_wah'], ana_io=a_io))
    # analytic sweep to large cardinality
    for C in (100, 316, 1000, 3162, 10000, 31623, 100000, 316228, 1000000):
        out['analytic'] += run_analytic(C, 10_000_000)
        print('analytic C=%d done' % C, flush=True)
    json.dump(out, open('../results/exp1_results.json', 'w'), indent=1)
    print('wrote ../results/exp1_results.json')


if __name__ == '__main__':
    main()
