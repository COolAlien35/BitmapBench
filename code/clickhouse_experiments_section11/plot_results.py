"""Render report figures from recorded CSVs; never connects to ClickHouse."""
from pathlib import Path
import os
os.environ.setdefault('MPLCONFIGDIR', '/private/tmp/bitmapbench-mpl')
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parent
LOCAL = ROOT.parent / 'clickhouse_range_benchmark/results'
CLOUD = ROOT / 'cloud/results/final_reduced'
OUT = ROOT / 'report/figures'
OUT.mkdir(parents=True, exist_ok=True)
plt.rcParams.update({'font.size': 10, 'axes.spines.top': False,
                     'axes.spines.right': False, 'pdf.fonttype': 42})
ORDER = ['equality', 'range_1', 'range_2', 'range_3', 'range_4', 'binary']
LABELS = ['Equality', 'Range <1000>', 'Range <32,32>',
          'Range <10,10,10>', 'Range <5,6,6,6>', 'Binary']
COLORS = dict(zip(ORDER, plt.get_cmap('tab10').colors))


def save(fig, name):
    for ext in ['png', 'pdf']:
        fig.savefig(OUT / f'{name}.{ext}', dpi=220, bbox_inches='tight')
    plt.close(fig)


def main():
    sizes = pd.read_csv(LOCAL / 'storage.csv', dtype={'design': str})
    times = pd.read_csv(LOCAL / 'summary.csv', dtype={'design': str})
    joined = sizes.merge(times, on=['cardinality', 'design'])
    fig, axes = plt.subplots(1, 2, figsize=(11, 4.2), layout='constrained')
    for ax, c in zip(axes, [100, 1000]):
        rows = joined[joined.cardinality == c]
        for i, (_, r) in enumerate(rows.iterrows()):
            ax.scatter(r.disk_bytes/1024, r.median_server_ms, s=55)
            ax.annotate('<'+r.design.replace('x', ',')+'>',
                        (r.disk_bytes/1024, r.median_server_ms),
                        xytext=(6, -17 if i == 0 else 8), textcoords='offset points', fontsize=9)
        baseline = times[(times.cardinality == c) & (times.design == 'column_scan')].iloc[0]
        ax.axhline(baseline.median_server_ms, color='black', ls='--', label='Column scan')
        ax.set(xscale='log', xlabel='Active index part size (KiB; log scale)',
               ylabel='Median server latency (ms)', title=f'Track A: C = {c:,}')
        ax.margins(x=.28, y=.25)
        ax.legend(loc='lower left', fontsize=9)
        ax.grid(alpha=.2)
    save(fig, 'fig11_1_local_space_time')

    kinds = pd.read_csv(LOCAL / 'summary_by_kind.csv', dtype={'design': str})
    fig, axes = plt.subplots(1, 2, figsize=(12, 4.4), layout='constrained')
    for ax, c in zip(axes, [100, 1000]):
        order = ['column_scan'] + sizes[sizes.cardinality == c].design.tolist()
        p = kinds[kinds.cardinality == c].pivot(index='design', columns='kind', values='median_server_ms').loc[order, ['le', 'between', 'eq']]
        p.columns = ['Upper bound', 'Bounded range', 'Equality']
        p.index = ['Scan'] + ['<'+x.replace('x', ',')+'>' for x in order[1:]]
        p.plot.bar(ax=ax, rot=25, width=.8)
        ax.set(title=f'Track A: C = {c:,}', xlabel='', ylabel='Median server latency (ms)')
        ax.set_ylim(0, p.to_numpy().max()*1.35)
        ax.legend(fontsize=8)
        ax.grid(axis='y', alpha=.2)
    save(fig, 'fig11_2_local_predicates')

    cs = pd.read_csv(CLOUD / 'storage.csv').set_index('config').loc[ORDER]
    fig, ax = plt.subplots(figsize=(10, 4.8), layout='constrained')
    bars = cs[['raw_MiB', 'serialized_MiB', 'storage_MiB']].copy()
    bars.columns = ['Packed theoretical bits', 'Serialized table data', 'Active index parts']
    bars.index = LABELS
    bars.plot.bar(ax=ax, logy=True, rot=15)
    ax.set(title='Track B: storage representation and compression', xlabel='', ylabel='Storage (MiB; log scale)')
    ax.legend(fontsize=9)
    ax.grid(axis='y', alpha=.2)
    save(fig, 'fig11_3_cloud_storage')

    ct = pd.read_csv(CLOUD / 'summary.csv')
    fig, axes = plt.subplots(1, 2, figsize=(12, 4.8))
    offsets = {'equality': (8, -18), 'range_1': (-22, -18), 'range_2': (8, 8),
               'range_3': (8, 16), 'range_4': (-5, -24), 'binary': (-12, 12)}
    for ax, workload in zip(axes, ['equality', 'range']):
        rows = ct[ct.workload == workload].set_index('config')
        for i, name in enumerate(ORDER):
            r = rows.loc[name]
            ax.scatter(r.storage_MiB, r.median_ms, color=COLORS[name], s=65,
                       label=f'{i+1}: {LABELS[i]}')
            ax.annotate(str(i+1), (r.storage_MiB, r.median_ms), xytext=offsets[name],
                        textcoords='offset points', fontsize=10,
                        arrowprops=dict(arrowstyle='-', color=COLORS[name], lw=.6))
        h = rows.loc[ORDER]
        keep = h[[not ((h.storage_MiB <= r.storage_MiB) & (h.median_ms <= r.median_ms)
                       & ((h.storage_MiB < r.storage_MiB) | (h.median_ms < r.median_ms))).any()
                  for _, r in h.iterrows()]].sort_values('storage_MiB')
        ax.plot(keep.storage_MiB, keep.median_ms, ':', color='.4', label='Tested bitmap-only frontier')
        ax.axhline(rows.loc['baseline'].median_ms, color='black', ls='--', label='Numeric scan (no extra index)')
        ax.set(xscale='log', xlabel='Additional active index parts (MiB; log scale)',
               ylabel='Median server query latency (ms)', title=f'Track B: {workload} workload')
        ax.set_ylim(3, 19)
        ax.set_xlim(.85, 23)
        ax.grid(alpha=.2)
    handles, labels = axes[0].get_legend_handles_labels()
    fig.legend(handles, labels, loc='lower center', ncol=4, fontsize=8, frameon=False)
    fig.tight_layout(rect=[0, .16, 1, 1])
    save(fig, 'fig11_4_cloud_space_time')

    cp = pd.read_csv(CLOUD / 'predicate_summary.csv')
    p = cp.pivot(index='config', columns='predicate', values='median_ms').loc[['baseline']+ORDER, ['=', '!=', '<', '<=', '>', '>=']]
    p.index = ['Scan'] + LABELS
    fig, ax = plt.subplots(figsize=(11, 4.8), layout='constrained')
    p.plot.bar(ax=ax, rot=15, width=.85)
    ax.set(title='Track B: performance by predicate', xlabel='', ylabel='Median server query latency (ms)')
    ax.legend(title='Predicate', ncol=6, loc='upper left', fontsize=9)
    ax.set_ylim(0, 20)
    ax.grid(axis='y', alpha=.2)
    save(fig, 'fig11_5_cloud_predicates')

    raw = pd.read_csv(CLOUD / 'queries_with_logs.csv')
    raw['workload'] = np.where(raw.predicate.isin(['=', '!=']), 'equality', 'range')
    fig, axes = plt.subplots(1, 2, figsize=(12, 4.5), layout='constrained')
    for ax, workload in zip(axes, ['equality', 'range']):
        rows = raw[raw.workload == workload]
        ax.boxplot([rows[rows.config == name].log_ms.to_numpy() for name in ['baseline']+ORDER],
                   tick_labels=['Scan', 'EQ', 'R1', 'R2', 'R3', 'R4', 'Binary'], showfliers=True)
        ax.set(title=f'Track B: {workload} latency distribution', ylabel='Server query latency (ms)')
        ax.grid(axis='y', alpha=.2)
    save(fig, 'appendix_cloud_latency_distribution')
    print(f'Saved six figures in PNG and PDF: {OUT}')


if __name__ == '__main__':
    main()
