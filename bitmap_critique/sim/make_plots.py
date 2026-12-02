"""Generate the three focused extension figures from ../results/*.json."""
import json, math
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

plt.rcParams.update({'figure.dpi': 130, 'font.size': 10, 'axes.grid': True, 'grid.alpha': 0.25,
                     'axes.spines.top': False, 'axes.spines.right': False})
R = '../results/'
P = '../plots/'
kn = json.load(open(R + 'exp1b_knee.json'))
e2 = json.load(open(R + 'exp2_results.json'))
e4 = json.load(open(R + 'exp4_results.json'))

COL = {'R1': '#c0392b', 'E1': '#2471a3', 'R2': '#e67e22', 'R3': '#7d3c98', 'bin': '#27ae60'}


def fmt_base(b):
    return '[2]*%d' % len(b) if all(x == 2 for x in b) else str(b)


# ---------------------------------------------------------------- Fig 1
def fig1():
    by = {}
    for r in e1['analytic']:
        by.setdefault(r['C'], {})[(r['design'], r['enc'])] = r
    Cs = sorted(by)
    g = lambda key: [by[C][key]['wah_words'] / by[C][key]['N'] for C in Cs]
    fig, ax = plt.subplots(1, 2, figsize=(11.5, 4.3))
    a = ax[0]
    a.plot(Cs, g(('n1', 'R')), 'o-', c=COL['R1'], label='1-component range (R1)')
    a.plot(Cs, g(('n2-knee', 'R')), 's-', c=COL['R2'], lw=2.5, label="paper's knee: 2-comp range (Thm 7.1)")
    a.plot(Cs, g(('n3-spaceopt', 'R')), '^-', c=COL['R3'], label='3-component range')
    a.plot(Cs, g(('n1', 'E')), 'D-', c=COL['E1'], label='1-component equality (E1)')
    a.plot(Cs, g(('binary', 'R')), 'v-', c=COL['bin'], label='binary (max components)')
    a.axhline(4, ls='--', c='k', lw=1)
    a.text(110, 4.6, 'B-tree-sized budget (~4x base data)', fontsize=8)
    # simulated points
    for r in e1['sim']:
        if r['dist'] == 'uniform' and r['design'] in ('n1', 'n2-knee') and r['enc'] in 'ER':
            c = COL['R1'] if (r['design'] == 'n1' and r['enc'] == 'R') else COL['E1'] if r['design'] == 'n1' else COL['R2']
            if r['design'] == 'n2-knee' and r['enc'] == 'E':
                continue
            a.plot(r['C'], r['wah_words'] / r['N'], 'k.', ms=9, zorder=5)
    a.plot([], [], 'k.', ms=9, label='exact simulation (N=500k)')
    a.set_xscale('log'); a.set_yscale('log')
    a.set_xlabel('attribute cardinality C'); a.set_ylabel('WAH-compressed index size / base data size')
    a.set_title('(a) Index size with WAH compression')
    a.legend(fontsize=7.5, loc='upper left')
    b = ax[1]
    b.plot(Cs, [by[C][('n1', 'R')]['wah_words'] / by[C][('n1', 'E')]['wah_words'] for C in Cs], 'o-', c=COL['R1'])
    b.plot(Cs, [by[C][('n1', 'R')]['wah_words'] / by[C][('n1', 'E')]['wah_words'] * 0 + 1 for C in Cs], '--', c=COL['E1'],
           label='paper (uncompressed): b-1 vs b bitmaps -> ratio ~ 1')
    b.set_xscale('log'); b.set_yscale('log')
    b.set_xlabel('attribute cardinality C'); b.set_ylabel('size(R1) / size(E1)')
    b.set_title('(b) Section 5 comparison, redone with compression')
    b.legend(fontsize=8)
    fig.tight_layout(); fig.savefig(P + 'fig1_index_size_vs_cardinality.png'); plt.close(fig)


# ---------------------------------------------------------------- Fig 2
def fig2(Cpick=100000):
    e = [x for x in kn if x['C'] == Cpick][0]
    fig, ax = plt.subplots(1, 3, figsize=(15, 4.4))
    specs = [('all_paper', 'paper_frontier', 'paper_knee', 'space: # bitmaps', 'time: avg # bitmap scans',
              "(a) Paper's cost model (uncompressed, scans)"),
             ('all_wah', 'wah_frontier', 'wah_knee', 'space: WAH words / N', 'time: avg words read / N',
              '(b) WAH-compressed, paper query mix (A op v)'),
             ('all_wah2rq', 'wah2rq_frontier', 'wah2rq_knee', 'space: WAH words / N', 'time: avg words read / N',
              '(c) WAH-compressed, two-sided range (BETWEEN)')]
    for a, (allk, frk, knk, xl, yl, tt) in zip(ax, specs):
        pts = e[allk]
        for enc, mk, cc in (('R', 'o', '#e59866'), ('E', 's', '#85c1e9')):
            xs = [p[0] for p in pts if p[2][1] == enc]
            ys = [p[1] for p in pts if p[2][1] == enc]
            a.scatter(xs, ys, marker=mk, c=cc, s=28, edgecolor='k', lw=.3,
                      label='range-encoded' if enc == 'R' else 'equality-encoded')
        fr = e[frk]
        a.plot([p[0] for p in fr], [p[1] for p in fr], '-', c='k', lw=1, label='Pareto frontier')
        e1 = [p for p in pts if p[2][0] == 1 and p[2][1] == 'E'][0]
        a.scatter([e1[0]], [e1[1]], marker='D', s=110, c='#2471a3', edgecolor='k', zorder=6, label='E1 (value-list)')
        k = e[knk]
        a.scatter([k[0]], [k[1]], marker='*', s=260, c='gold', edgecolor='k', zorder=7, label='knee (paper definition)')
        a.set_xscale('log'); a.set_xlabel(xl); a.set_ylabel(yl); a.set_title(tt, fontsize=9.5)
        if allk == 'all_paper':
            a.set_yscale('log')
        if 'WAH' in xl:
            a.axvline(4, ls='--', c='k', lw=.8)
    ax[0].legend(fontsize=7.5)
    fig.suptitle('Space-time tradeoff for C = %s, N = 10^7 (every n=1..%d component space-optimal base + n=2 family)' % (
        format(Cpick, ','), math.ceil(math.log2(Cpick))), y=1.02, fontsize=10)
    fig.tight_layout(); fig.savefig(P + 'fig2_tradeoff_three_models.png', bbox_inches='tight'); plt.close(fig)


# ---------------------------------------------------------------- Fig 3
def fig3():
    Cs = [e['C'] for e in kn]
    dm, d2 = [], []
    for e in kn:
        E1m, E12 = e['e1_mix'], e['e1_2rq']
        dm.append(sum(1 for p in e['all_wah'] if p[0] <= E1m[0] and p[1] < E1m[1] - 1e-9))
        d2.append(sum(1 for p in e['all_wah2rq'] if p[0] <= E12[0] and p[1] < E12[1] - 1e-9))
    fig, ax = plt.subplots(figsize=(6.4, 4))
    ax.plot(Cs, dm, 'o-', c=COL['R2'], label="paper's query mix (A op v)")
    ax.plot(Cs, d2, 's-', c=COL['E1'], label='two-sided range queries (BETWEEN)')
    ax.axhline(0, c='k', lw=.8)
    ax.set_xscale('log'); ax.set_xlabel('attribute cardinality C')
    ax.set_ylabel('# candidate indexes that dominate E1\n(smaller AND faster)')
    ax.set_title('Is the plain value-list index ever "beaten"?\n(0 = E1 is on the Pareto frontier)', fontsize=10)
    ax.legend()
    fig.tight_layout(); fig.savefig(P + 'fig3_E1_dominance.png'); plt.close(fig)


# ---------------------------------------------------------------- Fig 4
def fig4():
    Cs = [e['C'] for e in kn]
    fig, ax = plt.subplots(1, 2, figsize=(11.5, 4.2))
    ax[0].plot(Cs, [e['paper_knee_design_wah'][0] for e in kn], 's-', c=COL['R2'], lw=2)
    ax[0].axhline(4, ls='--', c='k', lw=1)
    ax[0].text(55, 4.5, 'B-tree-sized (~4x)', fontsize=8)
    ax[0].set_xscale('log'); ax[0].set_yscale('log')
    ax[0].set_xlabel('attribute cardinality C')
    ax[0].set_ylabel('size of the "knee" index / base data')
    ax[0].set_title('(a) Size of the 2-component knee index (Thm 7.1)')
    ns = [e['budget4_mix'][2][0] for e in kn]
    ax[1].step(Cs, ns, where='mid', c=COL['R3'], lw=2.5, marker='o')
    ax[1].axhline(2, ls=':', c=COL['R2'])
    ax[1].text(55, 2.07, "paper's recommendation: n = 2", fontsize=8, color=COL['R2'])
    ax[1].set_xscale('log'); ax[1].set_ylim(0.8, 5.2)
    ax[1].set_xlabel('attribute cardinality C'); ax[1].set_ylabel('# components of fastest index within 4x budget')
    ax[1].set_title('(b) Best design under a B-tree-sized space budget (WAH, paper query mix)')
    fig.tight_layout(); fig.savefig(P + 'fig4_knee_size_and_budget.png'); plt.close(fig)


# ---------------------------------------------------------------- Fig 5
def fig5():
    rows = e2['exp2']['1000']
    fig, ax = plt.subplots(1, 2, figsize=(11.5, 4.2))
    x = [r['ratio'] for r in rows]
    y = [r['eq4'] - r['exact'] for r in rows]
    kind = [r['kind'] for r in rows]
    ax[0].scatter([a for a, k in zip(x, kind) if k == 'tight'], [b for b, k in zip(y, kind) if k == 'tight'],
                  s=14, c='#27ae60', label='"tight" bases (product ~ C)')
    ax[0].scatter([a for a, k in zip(x, kind) if k == 'seed'], [b for b, k in zip(y, kind) if k == 'seed'],
                  s=14, c='#c0392b', alpha=.6, label="heuristic's seed indexes (FindSmallestN)")
    ax[0].axhline(0, c='k', lw=.8)
    ax[0].set_xscale('log'); ax[0].set_xlabel('prod(b_i) / C'); ax[0].set_ylabel('Eq.(4) minus exact expected scans')
    ax[0].set_title('(a) Eq.(4) overestimates when prod(b_i) >> C (C = 1000)')
    ax[0].legend(fontsize=8)
    ex = e2['worked_example']
    labels = ['seed <21,21,22>', 'refined <2,10,50>']
    mod = [ex['[21, 21, 22]']['eq4'], ex['[2, 10, 50]']['eq4']]
    exa = [ex['[21, 21, 22]']['exact'], ex['[2, 10, 50]']['exact']]
    w = .35
    ax[1].bar(np.arange(2) - w / 2, mod, w, label='paper, Eq.(4) (Section 8.2: 5.08 / 4.10)', color='#85c1e9')
    ax[1].bar(np.arange(2) + w / 2, exa, w, label='exact simulation of RangeEval-Opt', color='#e59866')
    for i, (a, b) in enumerate(zip(mod, exa)):
        ax[1].text(i - w / 2, a + .05, '%.2f' % a, ha='center', fontsize=9)
        ax[1].text(i + w / 2, b + .05, '%.2f' % b, ha='center', fontsize=9)
    ax[1].set_xticks(range(2)); ax[1].set_xticklabels(labels); ax[1].set_ylim(0, 6)
    ax[1].set_ylabel('expected # bitmap scans')
    ax[1].set_title('(b) Sec 8.2 example: claimed gain 0.98, actual 0.59')
    ax[1].legend(fontsize=8, loc='lower right')
    fig.tight_layout(); fig.savefig(P + 'fig5_equation4_error.png'); plt.close(fig)


# ---------------------------------------------------------------- Fig 6
def fig6():
    t = e2['exp3']
    Cs = [50, 500, 1000, 2000]
    paper = {x['C']: x['paper_pct'] for x in t if 'paper_pct' in x}
    ours = {x['C']: x['pct_optimal'] for x in t if not x['exact']}
    exact = {x['C']: x['pct_optimal'] for x in t if x['exact']}
    fig, ax = plt.subplots(figsize=(6.6, 4))
    w = .26
    xs = np.arange(len(Cs))
    ax.bar(xs - w, [paper[c] for c in Cs], w, label='paper Table 2', color='#aeb6bf')
    ax.bar(xs, [ours[c] for c in Cs], w, label='reproduction (paper Eq.4 as cost)', color='#58d68d')
    ax.bar(xs + w, [exact.get(c, np.nan) for c in Cs], w, label='re-run with EXACT scan cost', color='#e59866')
    for i, c in enumerate(Cs):
        ax.text(i - w, paper[c] + .1, '%.1f' % paper[c], ha='center', fontsize=7.5)
        ax.text(i, ours[c] + .1, '%.1f' % ours[c], ha='center', fontsize=7.5)
        if c in exact:
            ax.text(i + w, exact[c] + .1, '%.1f' % exact[c], ha='center', fontsize=7.5)
    ax.set_ylim(93, 100); ax.set_xticks(xs); ax.set_xticklabels(['C=%d' % c for c in Cs])
    ax.set_ylabel('% of space budgets M where TimeOptHeur is optimal')
    ax.set_title('Heuristic accuracy: reproduces under Eq.(4), a bit worse under exact cost', fontsize=9.5)
    ax.legend(fontsize=8, loc='lower right')
    fig.tight_layout(); fig.savefig(P + 'fig6_table2_reproduction.png'); plt.close(fig)


# ---------------------------------------------------------------- Fig 7
def fig7():
    labels = [fmt_base(r['base']) for r in e4]
    x = np.arange(len(e4))
    fig, ax = plt.subplots(1, 2, figsize=(13, 4.4))
    paper = [77.6, 84.1, 89.1, 93.2, 94.0, 98.4]
    w = .38
    ax[0].bar(x - w / 2, paper, w, label='paper Table 4(a), cBS (zlib)', color='#aeb6bf')
    ax[0].bar(x + w / 2, [r['R']['cbs_pct'] for r in e4], w, label='our replication, cBS (zlib)', color='#58d68d')
    ax[0].set_xticks(x); ax[0].set_xticklabels(labels, rotation=20, fontsize=8)
    ax[0].set_ylim(60, 105); ax[0].set_ylabel('compressed / uncompressed size (%)')
    ax[0].set_title('(a) Replication of Table 4(a): matches to the decimal', fontsize=10)
    ax[0].legend(fontsize=8)
    mb = lambda v: v / 1e6
    r1 = e4[0]['R']; e1_ = e4[0]['E']; r2 = e4[1]['R']
    items = [('R1 raw\n(paper baseline)', mb(r1['bs_bytes']), '#e59866'),
             ('R1 + zlib\n(paper: 77.6%)', mb(r1['bs_bytes'] * r1['cbs_pct'] / 100), '#e59866'),
             ("R2 raw\n(paper's knee, <5,10>)", mb(r2['bs_bytes']), '#d35400'),
             ('E1 + zlib\n(NOT tested in paper)', mb(e1_['bs_bytes'] * e1_['cbs_pct'] / 100), '#2471a3'),
             ('E1 + WAH\n(NOT tested)', mb(e1_['bs_bytes'] * e1_['wah_pct'] / 100), '#5dade2')]
    ax[1].bar(range(len(items)), [i[1] for i in items], color=[i[2] for i in items])
    for i, it in enumerate(items):
        ax[1].text(i, it[1] + .5, '%.1f' % it[1], ha='center', fontsize=9)
    ax[1].set_xticks(range(len(items))); ax[1].set_xticklabels([i[0] for i in items], fontsize=8)
    ax[1].set_ylabel('index size (MB), TPC-D Lineitem.Quantity, C=50')
    ax[1].set_title('(b) "Decompose rather than compress" (Sec 9.3) depends on the starting encoding', fontsize=10)
    fig.tight_layout(); fig.savefig(P + 'fig7_zlib_replication.png'); plt.close(fig)


if __name__ == '__main__':
    for f in (fig4, fig5, fig7):
        f()
        print('ok', f.__name__)
