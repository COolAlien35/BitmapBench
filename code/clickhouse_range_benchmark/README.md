# ClickHouse range-encoded mixed-radix benchmark

This is Track A of the [combined Section 11 experiments](../clickhouse_experiments_section11/README.md).
The [combined report guide](../clickhouse_experiments_section11/report/SECTION11_REPORT_GUIDE.md)
and generated figures supersede the original planning file's pending-deliverable notes.

This is an executed ClickHouse experiment, rather than the repository's Python
bitmap simulation. Results were measured on the local Apple Silicon machine
using ClickHouse 26.12.1.1347, downloaded from the official master build endpoint.
This is a development build; pin a released build for publication or comparisons
across machines. See `results/metadata.json` for the run identity.

## Setup and method

- 100,000 rows per attribute; cardinalities 100 and 1,000, values 0 through C-1.
- Exactly balanced values with row IDs assigned in deterministic hash order,
  avoiding value-clustered row IDs. Same data for every design at each cardinality.
- Four decompositions per cardinality, all with product exactly C.
- Bases listed **least significant first**, matching `common/bitmap_utils.py`.
- Component range bitmap `B[i,j]` contains row IDs with digit i <= j.
  Store j=0..base_i-2, omitting the implicit all-one final bitmap.
- One shared universe bitmap per table, reported separately (27 bytes here).
- One row per index, one AggregateFunction(groupBitmap, UInt32) column per bitmap,
  in a MergeTree table. All designs use ClickHouse's own bitmap representation.
- 20 predicates per cardinality: 7 upper-bound, 10 bounded-range, 3 equality.
  Ten timed repetitions, randomized across designs and predicates, following
  correctness and warm-up passes: 200 measurements per design, 2,000 total.
- One query thread; result and query-condition caches disabled. Storage/OS caches
  are warm. No concurrent load was intentionally generated.
- Time is server-reported HTTP `X-ClickHouse-Summary.elapsed_ns`, converted to ms.
  Separate client round-trip times are saved. Server times include query parsing,
  planning, column retrieval, deserialization and bitmap operations; these are
  **not isolated CPU timings of the bitmap operation**.
- Storage is serialized bitmap payload size (`length(hex(bitmap))/2`), plus
  separately measured complete active MergeTree part bytes from `system.parts`.
  Disk totals include the universe bitmap, metadata, marks and storage compression.
- Build times include HTTP round trip and table creation, not only bitmap building.

## Measured results

Median server latency across the fixed mixed-predicate workload. KiB = 1,024 bytes.

| C | Bases | Stored range bitmaps | Bitmap payload KiB | Total disk KiB | Median ms | p95 ms |
|---:|:---|---:|---:|---:|---:|---:|
| 100 | <100> | 99 | 1492.3 | 1170.7 | 0.422 | 0.461 |
| 100 | <10,10> | 18 | 285.8 | 223.7 | 0.552 | 0.650 |
| 100 | <4,5,5> | 11 | 176.3 | 137.5 | 0.636 | 0.823 |
| 100 | <2,2,5,5> | 10 | 160.3 | 125.0 | 0.716 | 0.906 |
| 1000 | <1000> | 999 | 14917.9 | 11704.6 | 0.922 | 0.971 |
| 1000 | <25,40> | 63 | 966.3 | 752.6 | 0.553 | 0.689 |
| 1000 | <10,10,10> | 27 | 428.7 | 335.4 | 0.658 | 0.869 |
| 1000 | <5,5,5,8> | 19 | 304.5 | 235.2 | 0.711 | 0.971 |

Ordinary column-scan median: **0.830 ms** at C=100; **0.788 ms** at C=1000.

At C=100, <100> was fastest among tested indexes. At C=1000, <25,40> was
fastest. The four-component configurations minimized both measured index payload
and total disk bytes. Compared with <1000>, <5,5,5,8> used about 49 times less
serialized bitmap storage.

These are observed winners among four choices, not globally optimal bases. At
sub-millisecond scale, server overhead and table schema width matter. In
particular, the single-component C=1000 table has 1,000 columns including the
universe: schema/planning cost can help explain its higher query latency even
though its query expressions use fewer bitmap operations. No causal profiling
was performed. Do not generalize the ranking to different row counts, hardware,
data ordering/distributions, cache states, query mixes or table layouts.

## What decomposition did ClickHouse choose?

**None for the ordinary column query.** `results/native_explain.txt` records
`ReadFromMergeTree -> Filter -> Aggregating` for the native range predicates.
There is no automatically selected mixed-radix bitmap index in these plans.
The benchmark explicitly constructs each decomposition and generates its bitmap
query. The measured native column scan is a separate baseline.

For bases <10,10,10> and value 347, digits in this convention are (7,4,3).
To evaluate value <= threshold, combine components from low order to high order:

```
lower = B[0, threshold_digit_0]
lower = B[i, threshold_digit_i - 1]
        OR (B[i, threshold_digit_i] AND lower)
```

Missing digit -1 denotes empty; the final digit bitmap denotes universe. Simplify
these cases rather than storing them. A bounded range [lo,hi] is LE(hi) AND-NOT
LE(lo-1). Equality uses the same range expression with lo=hi.

## Validation

160 initial index query results matched actual column scans. All 2,000 timed
query answers were also checked. `code/validate_expressions.py` exhaustively
checks every threshold for all eight designs (4,400 cases) against exact sets.

## Reproduce

Start an isolated ClickHouse server with HTTP access on localhost port 18123.
The benchmark needs create-table and system.parts read permissions. It creates a
fresh `bitmapbench_<random>` database, without modifying existing databases.

```bash
python3 code/clickhouse_range_benchmark/code/validate_expressions.py
python3 code/clickhouse_range_benchmark/code/benchmark.py --rows 100000 --repeats 10
```

Override `--url` or `--output` as needed. The temporary server used for the saved
run stored data under `/private/tmp/bitmapbench-ch-data/`. Rerunning replaces the
result artifacts but uses a new database. Databases are retained for inspection;
remove only the run-specific database when finished.

## Artifacts

- `results/storage.csv`: exact bytes, bitmap counts and build times.
- `results/summary.csv`: pooled timing statistics per design.
- `results/summary_by_kind.csv`: latency separated by predicate type.
- `results/timings.csv`: every timed measurement.
- `results/workload.csv`: exact predicates and expected row counts.
- `results/queries.sql`: SQL executed, including construction and warm-up queries.
- `results/native_explain.txt`: native baseline plans.
- `results/metadata.json`: version, settings, dataset and run identity.
