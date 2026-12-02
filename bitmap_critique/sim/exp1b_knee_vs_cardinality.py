"""
Experiment 1b -- Where is the knee, really?  (paper Section 7, Theorem 7.1, Section 11 conclusions)

For each attribute cardinality C we enumerate a broad candidate set of indexes:
   - every n = 1 .. ceil(log2 C) with the space-optimal base (Theorem 6.1), both encodings
   - the n=2 index family  <ceil(C/b1), b1>  for b1 = sqrt(C) * {1/8,...,8}
and place them in the (space, time) plane under two cost models:
   MODEL-PAPER : space = #bitmaps,            time = avg #bitmap scans
   MODEL-WAH   : space = WAH words (N=10^7),  time = avg WAH words read
We then extract the Pareto frontier and apply *the paper's own* knee definition
(max LG/RG with LG>1, RG<1, gradients normalised by Space(I_p)/Time(I_1)).

WAH sizes use the closed-form model m_r(d), validated against exact simulation in exp1 (<1% error).
"""
import json, math
import numpy as np
import bmlib as m
from exp1_compressed_tradeoff import analytic_sizes

N = 10_000_000


def candidates(C):
    cand = {}
    nmax = math.ceil(math.log2(C))
    for n in range(1, nmax + 1):
        if n == 1:
            base = [C]
        else:
            b = m.spaceopt_base(C, n)
            if b is None or min(b) < 2:
                continue
            base = b
        cand[('n%d' % n, tuple(base))] = base
    for f in (0.125, 0.25, 0.5, 1, 2, 4, 8):
        b1 = max(2, int(round(math.sqrt(C) * f)))
        b2 = math.ceil(C / b1)
        if b2 >= 2 and b1 < C:
            cand[('n2var', (b2, b1))] = [b2, b1]
    cand[('n2knee', tuple(m.knee_base(C)))] = m.knee_base(C)
    return cand


def fmt_base(base):
    base = list(base)
    if all(b == 2 for b in base):
        return '[2]*%d' % len(base)
    return str(base)


def evaluate(C):
    V = np.arange(C) if C <= 4000 else np.unique(np.linspace(0, C - 1, 4000).astype(int))
    rng = np.random.default_rng(3)
    paper_pts, wah_pts, wah2_pts = [], [], []
    for (name, tb), base in candidates(C).items():
        for enc in 'ER':
            if all(b == 2 for b in base) and enc == 'E':
                continue
            sizes = analytic_sizes(C, base, enc, N)
            unit = [np.ones_like(s) for s in sizes]
            nb = sum(len(s) for s in sizes)
            lab = (len(base), enc, list(base))
            paper_pts.append((float(nb), float(m.avg_query_cost(base, enc, unit, V)), lab))
            tot = float(sum(s.sum() for s in sizes)) / N
            wah_pts.append((tot, float(m.avg_query_cost(base, enc, sizes, V)) / N, lab))
            wah2_pts.append((tot, m.avg_cost_2rq(base, enc, sizes, rng, C=C) / N, lab))
    return paper_pts, wah_pts, wah2_pts


def main():
    out = []
    for C in (50, 100, 200, 500, 1000, 2000, 5000, 10000, 30000, 100000, 300000, 1000000):
        pp, wp, w2 = evaluate(C)
        fp, fw, f2 = m.pareto(pp), m.pareto(wp), m.pareto(w2)
        kp, kw, k2 = m.knee_of(fp), m.knee_of(fw), m.knee_of(f2)
        # practical budget: time-optimal design with WAH size <= 4x base data (B-tree-sized, per Wu/Stockinger)
        def best_budget(pts, B):
            ok = [p for p in pts if p[0] <= B]
            return min(ok, key=lambda p: p[1]) if ok else None
        kneeD = [p for p in wp if p[2][2] == list(m.knee_base(C)) and p[2][1] == 'R'][0]
        e1 = [p for p in wp if p[2][0] == 1 and p[2][1] == 'E'][0]
        out.append(dict(C=C,
                        paper_frontier=fp, wah_frontier=fw, wah2rq_frontier=f2,
                        paper_knee=kp, wah_knee=kw, wah2rq_knee=k2,
                        budget4_mix=best_budget(wp, 4.0), budget4_2rq=best_budget(w2, 4.0),
                        paper_knee_design_wah=kneeD, e1_mix=e1,
                        e1_2rq=[p for p in w2 if p[2][0] == 1 and p[2][1] == 'E'][0],
                        all_paper=pp, all_wah=wp, all_wah2rq=w2))
        f = lambda k: ('n=%d %s %s' % (k[2][0], k[2][1], fmt_base(k[2][2]))) if k else 'None'
        print('C=%-8d knee paper-model: %-26s | WAH/mix: %-26s | WAH/2RQ: %-26s | knee size=%.2fN | best<=4N (mix): %s' % (
            C, f(kp), f(kw), f(k2), kneeD[0], f(best_budget(wp, 4.0))), flush=True)
    json.dump(out, open('../results/exp1b_knee.json', 'w'), indent=1)


if __name__ == '__main__':
    main()
