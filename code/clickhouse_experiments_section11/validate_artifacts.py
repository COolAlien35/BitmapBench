"""Audit saved results and the Cloud SQL generator offline; no server writes."""
import importlib.util
import json
from pathlib import Path
import re
import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parent
CLOUD = ROOT / 'cloud/results/final_reduced'
LOCAL = ROOT.parent / 'clickhouse_range_benchmark/results'


def main():
    q = pd.read_csv(CLOUD / 'queries_with_logs.csv')
    assert len(q) == 2310 and q.query_id.is_unique
    assert (q.expected == q.actual).all() and q.log_ms.notna().all()
    assert set(q.rep) == set(range(5))
    q['workload'] = np.where(q.predicate.isin(['=', '!=']), 'equality', 'range')
    for r in pd.read_csv(CLOUD / 'summary.csv').itertuples():
        g = q[(q.config == r.config) & (q.workload == r.workload)]
        assert len(g) == r.samples
        assert np.isclose(g.log_ms.median(), r.median_ms)
        assert np.isclose(g.log_ms.quantile(.95), r.p95_ms)
    for r in pd.read_csv(CLOUD / 'predicate_summary.csv').itertuples():
        g = q[(q.config == r.config) & (q.predicate == r.predicate)]
        assert len(g) == r.samples and np.isclose(g.log_ms.median(), r.median_ms)
        assert np.isclose(g.log_ms.quantile(.95), r.p95_ms)
    summary = pd.read_csv(CLOUD / 'summary.csv')
    computed = set()
    for workload, group in summary.groupby('workload'):
        for scope in ['all', 'bitmap_only']:
            h = group if scope == 'all' else group[group.config != 'baseline']
            for r in h.itertuples():
                dominates = (h.storage_MiB <= r.storage_MiB) & (h.median_ms <= r.median_ms) & ((h.storage_MiB < r.storage_MiB) | (h.median_ms < r.median_ms))
                if not dominates.any():
                    computed.add((workload, scope, r.config))
    saved = pd.read_csv(CLOUD / 'pareto.csv')
    assert computed == set(zip(saved.workload, saved.scope, saved.config))
    resources = q.groupby(['config', 'workload']).agg(
        samples=('query_id', 'size'), median_log_read_rows=('log_read_rows', 'median'),
        median_log_read_bytes=('log_read_bytes', 'median'),
        median_log_memory_bytes=('memory_usage', 'median'),
        p95_log_memory_bytes=('memory_usage', lambda x: x.quantile(.95))).reset_index()
    resources.to_csv(ROOT / 'report/cloud_resource_summary.csv', index=False)
    local = pd.read_csv(LOCAL / 'timings.csv', dtype={'design': str})
    assert len(local) == 2000 and (local.server_ms > 0).all()
    for r in pd.read_csv(LOCAL / 'summary.csv', dtype={'design': str}).itertuples():
        vals = local[(local.cardinality == r.cardinality) & (local.design == r.design)].server_ms
        assert len(vals) == r.queries and np.isclose(vals.median(), r.median_server_ms)
        # Original local driver uses nearest-rank p95, unlike pandas linear p95.
        assert np.isclose(sorted(vals)[int(np.ceil(.95*len(vals)))-1], r.p95_server_ms)

    spec = importlib.util.spec_from_file_location('cloud_driver', ROOT / 'cloud/clickhouse_benchmark_v2.py')
    driver = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(driver)
    # Give each distinct value one row, preserving the generator's set semantics.
    driver.N = driver.C
    checks = 0
    for config, (_, bases) in driver.CONFIGS.items():
        if not bases:
            continue
        env = {'bitmapAnd': lambda x,y:x&y, 'bitmapOr': lambda x,y:x|y,
               'bitmapCardinality': len, 'bitmapAndnotCardinality': lambda x,y:len(x-y)}
        factor = 1
        for i, b in enumerate(bases, 1):
            for t in range(b-1):
                env[f'b_{i}_{t}'] = {v for v in range(driver.C) if (v//factor)%b <= t}
            factor *= b
        for v in range(driver.C):
            for op in driver.OPS:
                sql, _ = driver.sql_for(config, op, v)
                expr = sql.removeprefix('SELECT ').split(' FROM ', 1)[0]
                actual = eval(expr, {'__builtins__': {}}, env)
                expected = {'=':1, '!=':driver.C-1, '<':v, '<=':v+1,
                            '>':driver.C-v-1, '>=':driver.C-v}[op]
                assert actual == expected, (config, op, v, sql)
                checks += 1
    result = {'cloud_timed_answers_checked': len(q), 'cloud_query_logs_complete': True,
              'cloud_summary_and_predicate_statistics_recomputed': True,
              'cloud_pareto_sets_recomputed': True, 'local_statistics_recomputed_from_samples': True,
              'local_timing_records': len(local), 'cloud_generator_exhaustive_value_predicate_checks': checks,
              'native_measurements': 'Screenshot transcriptions, not raw query-log exports. No new server run.'}
    path = ROOT / 'report/artifact_validation.json'
    path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
