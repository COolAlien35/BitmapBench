# Section 11 plan: ClickHouse evaluation of range-encoded base decompositions

This file specifies the report content and repository deliverables. It is a plan
with evidence-backed draft wording, not a claim that the proposed plots,
screenshots or organized SQL files already exist. The existing phase reports do
not contain Section 11; use this as a standalone insertion plan for the final report.

## 11.1 Objective and scope

Suggested wording:

> We evaluated explicitly constructed mixed-radix, range-encoded bitmap indexes
> in ClickHouse for attribute cardinalities 100 and 1,000. For each cardinality,
> we compared four base decompositions on the same 100,000-row dataset and
> measured stored index size, construction wall time and query latency. An
> ordinary column-scan query provided a separate baseline.

Immediately state:

> The benchmark selected the bases and generated the SQL. ClickHouse constructed
> the bitmap states and executed the bitmap operations. The native baseline
> plans did not select or construct a mixed-radix bitmap index.

Do not describe this as automatic index selection, an optimizer experiment,
or a comparison between bitmap compression algorithms.

## 11.2 Experimental setup

Include one compact setup table:

| Item | Executed configuration |
|---|---|
| Engine | ClickHouse 26.12.1.1347, official master development build |
| Execution | Local Apple Silicon machine; temporary server; one query thread |
| Dataset | 100,000 rows per cardinality; values 0..C-1 |
| Distribution | Exactly balanced values; deterministic hash-permuted row IDs |
| C=100 bases | <100>, <10,10>, <4,5,5>, <2,2,5,5> |
| C=1,000 bases | <1000>, <25,40>, <10,10,10>, <5,5,5,8> |
| Base convention | Least significant component first; product of bases equals C |
| Storage layout | One MergeTree table per index; one row; one bitmap column per stored threshold |
| Bitmap state | AggregateFunction(groupBitmap, UInt32), built by groupBitmapIfState and normalized by CAST |
| Predicates | 20 per cardinality: 7 upper-bound, 10 bounded-range, 3 equality |
| Repetitions | 10 timed repetitions; randomized interleaving; correctness and warm-up passes first |
| Measurement count | 200 timings per design, including baseline; 2,000 timings overall |
| Cache settings | Query-result and query-condition caches disabled; no forced storage/OS cache eviction |

Cite `results/metadata.json`, `results/workload.csv` and `code/benchmark.py`.
Do not invent CPU model, RAM, OS version or an exact stable release identifier:
these were not captured in the run metadata. Capture them for future runs.
The saved run used a development binary, which must be disclosed.

## 11.3 Index construction and query translation

Define digit decomposition and stored component bitmaps:

```
v = d0 + b0*d1 + b0*b1*d2 + ...
B[i,j] = { row_id : digit_i(value) <= j },  j = 0,...,bi-2
Stored component bitmap count = sum_i (bi - 1)
```

The final component threshold is implicitly all rows. Each index also stores one
shared universe bitmap, 27 serialized bytes in this run, outside that count.
Example: value 347 under <10,10,10> has digits (7,4,3), low-order first.

Explain LE(t) through the recurrence implemented in `le_expr`, with empty and
universe boundary simplifications. Explain a bounded range as
`LE(hi) AND-NOT LE(lo-1)` and equality as the same expression with lo=hi.
Use one short SQL construction excerpt and one query excerpt from the executed
archive. Keep the complete generated SQL in the repository rather than the report.

## 11.4 Metrics and measurement definitions

| Metric | Definition and source | Reporting rule |
|---|---|---|
| Component bitmap count | sum(bi-1), `storage.csv` | Exclude shared universe; disclose it separately |
| Serialized bitmap bytes | Sum of length(hex(component_bitmap))/2 | Representation bytes, not allocated RAM |
| Total disk bytes | Sum of active part bytes_on_disk in system.parts | Includes universe, metadata, marks and compression |
| Compressed/uncompressed column bytes | data_compressed_bytes / data_uncompressed_bytes | Keep in CSV; optional appendix table |
| Build wall time | Client wall time around CREATE TABLE AS SELECT | Includes table creation and HTTP; one observation per index |
| Server latency | HTTP X-ClickHouse-Summary.elapsed_ns / 1e6 | End-to-end server time, not isolated bitmap CPU time |
| Client latency | Python HTTP request/response wall time | Keep separate from server latency |
| Median, mean, p95 | Across 200 timed executions per design | Pooled over the fixed mixed-predicate workload |
| Predicate-specific median | Grouped by le, between, eq | Needed because pooled results conceal workload differences |

Use KiB = 1,024 bytes. Use three decimals for latency in ms. Report exact bytes
in the downloadable CSV. Do not call p95 a confidence interval or claim query
memory was measured: no RAM/peak-memory measurements were collected.

## 11.5 Main results table

Use this table, checked against `storage.csv` and `summary.csv`:

| C | Bases | Bitmaps | Payload KiB | Disk KiB | Build wall ms | Median server ms | p95 server ms |
|---:|---|---:|---:|---:|---:|---:|---:|
| 100 | <100> | 99 | 1492.3 | 1170.7 | 89.826 | 0.422 | 0.461 |
| 100 | <10,10> | 18 | 285.8 | 223.7 | 21.403 | 0.552 | 0.650 |
| 100 | <4,5,5> | 11 | 176.3 | 137.5 | 15.765 | 0.636 | 0.823 |
| 100 | <2,2,5,5> | 10 | 160.3 | 125.0 | 14.188 | 0.716 | 0.906 |
| 1000 | <1000> | 999 | 14917.9 | 11704.6 | 1019.853 | 0.922 | 0.971 |
| 1000 | <25,40> | 63 | 966.3 | 752.6 | 59.655 | 0.553 | 0.689 |
| 1000 | <10,10,10> | 27 | 428.7 | 335.4 | 28.438 | 0.658 | 0.869 |
| 1000 | <5,5,5,8> | 19 | 304.5 | 235.2 | 23.461 | 0.711 | 0.971 |

Put baseline timings in a separate row/table because baseline index size was not
measured. Baseline median / p95: C=100, 0.830 / 0.897 ms;
C=1000, 0.788 / 0.873 ms. Do not give baseline storage as zero.

## 11.6 Findings: precise wording to use

1. **Fastest tested designs.** “Among the four tested decompositions, <100>
   had the lowest pooled median server latency at C=100 (0.422 ms), while
   <25,40> had the lowest at C=1,000 (0.553 ms).”
2. **Smallest tested indexes.** “The four-component designs used the least
   serialized bitmap storage and total disk storage at both cardinalities.”
3. **Space reduction.** “Relative to the single-component design, the
   four-component design used approximately 9.31 times less serialized bitmap
   storage at C=100 and 48.99 times less at C=1,000.”
4. **Baseline comparison.** “The fastest bitmap designs had pooled median
   latencies approximately 1.97 times and 1.42 times faster than the corresponding
   column-scan baselines.” These are ratios of observed medians, not mean per-query
   speedups, guaranteed gains or statistically established population effects.
5. **Predicate dependence.** “At C=1,000, <5,5,5,8> had a lower pooled median
   than the baseline (0.711 versus 0.788 ms), but a higher bounded-range median
   (0.861 versus 0.807 ms). The overall ranking therefore depends on query mix.”
6. **Single component is not always fastest.** “At C=1,000, <1000> was slower
   than the column-scan baseline in pooled median latency (0.922 versus 0.788 ms),
   despite its short bitmap expressions.”
7. **Construction observation.** “Observed construction wall time decreased
   from 89.826 to 14.188 ms at C=100 and from 1019.853 to 23.461 ms at C=1,000
   between the tested single- and four-component designs.” State these are single
   measurements; do not attach statistical significance.

Separate interpretation from observation:

> Wide-table schema handling, planning, bitmap reads and deserialization may
> contribute to the measured trade-off. The <1000> index has 1,000 columns
> including the universe. No profiling experiment isolated these contributions.

Do not say that we proved a theoretical optimum, found a knee, verified an
asymptotic law, compared equality versus range encoding, or established why a
design was slower. None of those claims follows from this experiment.

## 11.7 Figures to produce from saved data

No plots have been generated for this experiment yet. Generate publication-ready
PDF/SVG and PNG versions from the CSVs; use a reproducible plotting script.

| Proposed figure | Content | Source | Purpose |
|---|---|---|---|
| Fig. 11.1 — Index size | Two panels by C; paired payload and total-disk bars, logarithmic KiB axis | storage.csv | Show measured storage trade-off |
| Fig. 11.2 — Query latency | Two panels by C; median and p95 as separately labelled markers; baseline horizontal line | summary.csv | Compare end-to-end server latency |
| Fig. 11.3 — Latency by predicate | Two panels by C; grouped bars for LE, BETWEEN, equality, including baseline | summary_by_kind.csv | Expose query-mix dependence |
| Fig. 11.4 — Space versus time | Labelled points; x=payload KiB, logarithmic; y=pooled median ms; separate C panels | storage.csv + summary.csv | Display the measured trade-off among tested designs |

If space is tight, retain Figures 11.1–11.3 and the main results table; make
Figure 11.4 optional. A build-time plot is optional appendix material because
only one construction measurement was collected per design. Do not use p95 as
an error bar implying uncertainty around the median. Do not draw a theoretical
frontier or a fitted optimum through four samples.

## 11.8 Screenshots and execution evidence

No screenshots were captured during the original run. Existing CSV, SQL and
text artifacts are the original evidence. Screenshots of a later replay must
be labelled as a replay and must not be presented as the original timing run.

| Proposed screenshot | What to show | Placement |
|---|---|---|
| SS-11.1 | ClickHouse version and stored bitmap column types for one index | Appendix; optional |
| SS-11.2 | One native range query and EXPLAIN PLAN, showing scan/filter/aggregate | Main report only if required; text plan is clearer |
| SS-11.3 | One generated bitmap range query and matching native count | Appendix correctness example |
| SS-11.4 | Storage query output for the eight index tables | Appendix; optional, CSV table is authoritative |

Prefer selectable SQL and EXPLAIN text over screenshots where possible. Do not
include environment setup errors, download output or duplicate screenshots of
every design. Do not invent a screenshot of automatic decomposition selection.

## 11.9 SQL and repository deliverables

Already saved:

- `code/benchmark.py`: data generation, construction, query translation and timing.
- `code/validate_expressions.py`: exhaustive threshold checks.
- `results/queries.sql`: original executed SQL archive, including repeated queries.
- `results/{metadata.json,storage.csv,summary.csv,summary_by_kind.csv,timings.csv,workload.csv}`.
- `results/native_explain.txt` and `results/validation.txt`.

Planned additions under this experiment directory:

```
sql/
  README.md                 execution order, parameters and connection requirements
  00_settings.sql           settings used by the benchmark (originally HTTP parameters)
  01_dataset.sql            deterministic raw data creation for C=100 and C=1000
  02_build_indexes.sql      complete construction SQL for all eight designs
  03_query_examples.sql     matched native/bitmap LE, BETWEEN and equality examples
  04_storage_metrics.sql    serialized payload, universe and active-part sizes
  05_native_explain.sql     baseline plan inspection statements
  06_correctness.sql        native versus bitmap count comparisons
code/
  export_report_sql.py      extract organized SQL from this run or generate from the same helpers
  plot_results.py           deterministic figures from saved CSVs
results/
  figures/                  Fig. 11.1–11.4 outputs
  screenshots/              optional, labelled replay evidence
```

Preserve the original `results/queries.sql` unchanged. Use a documented database
placeholder for runnable SQL, with identifiers substituted before execution.
Label reorganized SQL as an extraction or reproduction of the recorded run.
Preserve types, boundary simplifications and settings. `00_settings.sql` is a
translation of the logged HTTP settings, not an original standalone script.
Do not add new timed results to the original CSVs during screenshot collection.
If rerunning, use a separate output directory and metadata record.

## 11.10 Correctness and limitations

Suggested wording:

> All 160 initial bitmap-query results matched the corresponding native scan
> counts. All 2,000 timed results were checked against the expected counts. The
> expression generator additionally passed 4,400 exhaustive threshold checks
> against exact Python sets across the eight decompositions.

State the limits explicitly: one machine, one development build, one row count,
balanced data, one row ordering, four designs per cardinality, a fixed workload,
warm-up rather than a controlled cold-cache experiment, and sub-millisecond
latencies sensitive to server overhead. No measured peak RAM, isolated CPU time,
I/O decomposition, automatic base selection, alternative bitmap compression,
statistical significance test or exhaustive base search.

Count agreement checks cardinalities; it is not a row-by-row identity comparison
of every materialized result bitmap. The exhaustive Python checks establish the
threshold translation's set semantics independently of ClickHouse storage.

## Completion checklist for writing Section 11

1. Use the setup table, metric definitions and checked main results table above.
2. Include native-baseline and explicitly constructed-index distinction early.
3. Generate figures from the saved CSVs; visually inspect units, labels and values.
4. Extract and review the organized SQL without changing the original archive.
5. Include the predicate-dependent finding, not just pooled winners.
6. Cite exact artifact filenames beside tables and figure captions.
7. Mark replay screenshots as replay, if screenshots are required.
8. End with the measured trade-off and experimental limits; avoid universal claims.
