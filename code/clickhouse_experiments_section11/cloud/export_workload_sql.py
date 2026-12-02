"""Reconstruct the final workload SQL from the preserved driver, without executing it."""
from pathlib import Path
from clickhouse_benchmark_v2 import CONFIGS, VALUES, OPS, sql_for

out = Path(__file__).resolve().parent / 'sql/benchmark_workload.sql'
statements = [
    '-- Reconstructed from the preserved v2 driver; not an original SQL capture.',
    '-- One instance per design/operator/threshold (462 cases).',
    '-- Original execution order was randomized; warm-ups and repetitions are omitted.',
    '-- Tables must already exist. Original per-query log_comment was run-specific.',
]
for config in CONFIGS:
    for op in OPS:
        for value in VALUES:
            sql, _ = sql_for(config, op, value)
            statements.append(f'\n-- {config}: A {op} {value}\n{sql} SETTINGS use_query_cache=0, max_threads=4;')
out.write_text('\n'.join(statements)+'\n')
print(f'Wrote 462 reconstructed query cases to {out}')
