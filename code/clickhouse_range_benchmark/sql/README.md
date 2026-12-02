# Extracted local SQL

These files reorganize the original `../results/queries.sql` without rerunning it.
Only the generated database identifier is replaced with `bitmapbench_report_local`.
The original archive is preserved unchanged.

1. `00_settings.sql`: settings translated from original HTTP parameters.
2. `01_dataset.sql`: fresh database and deterministic datasets.
3. `02_build_indexes.sql`: all eight range-encoded index constructions.
4. `03_queries.sql`: every distinct recorded query, including both scan and
   bitmap counts. Pair queries by predicate using `../results/workload.csv`.
5. `04_storage.sql`: bitmap payload, universe and complete active-part metrics.
6. `05_explain.sql`: native baseline plans.

Run construction statements only in a fresh schema. The Python benchmark remains
the canonical source of workload ordering, correctness assertions and timings.
The extraction removes repeated warm-up/timed SQL; replaying this file is not a
reproduction of timing order or the timing method. Regenerate with
`python3 code/clickhouse_range_benchmark/code/export_report_sql.py`.
