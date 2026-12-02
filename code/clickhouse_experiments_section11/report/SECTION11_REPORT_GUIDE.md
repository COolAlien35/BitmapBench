# Section 11 — Bitmap Index Design and Evaluation in ClickHouse

Use Sections 11.1–11.8 below as the chapter structure. The quoted paragraphs are
ready to adapt into the report. Tables and captions use the recorded artifacts.
Keep the local and Cloud experiments separate throughout. Target 6–8 pages;
place raw SQL, logs and additional figures in the repository/appendix.

Review status: both experiments' CSV summaries were independently recomputed;
all five supplied Cloud plots were inspected; native screenshots already on
GitHub were inspected and transcribed. Six clearer report figures were generated
from the saved CSVs. No database experiments were rerun during this review.

## 11.1 Objective and scope

> We evaluated bitmap index designs in ClickHouse through three investigations:
> a local range-decomposition benchmark, a Cloud comparison of explicit equality
> and range indexes, and an investigation of a native text index. The experiments
> examine how base decomposition, bitmap representation and query execution
> affect measured storage and latency.
>
> For the explicit indexes, our programs selected the bases and generated SQL;
> ClickHouse constructed, stored and queried the bitmap states. For the native
> text index, ClickHouse built the index after an explicit index declaration.
> Neither experiment demonstrates automatic mixed-radix base selection.

No figure needed here. Avoid calling the numeric scan a bitmap index.

## 11.2 Experimental setup and metric definitions

Include **Table 11.1**, then one paragraph defining storage and timing boundaries.

| Configuration | Track A: local | Track B: Cloud |
|---|---|---|
| ClickHouse | 26.12.1.1347, master development build | 26.6.1.2455, screenshot 1 |
| Rows | 100,000 per cardinality | 1,000,000 |
| Attribute cardinality | 100 and 1,000 | 1,000 |
| Values/order | Exactly balanced; hash-permuted row IDs | Deterministic approximately uniform values |
| Index layout | One wide row, bitmap per threshold column | One row per bitmap, keyed by component/value |
| Query threads | 1 | Cap of 4 |
| Workload per design | 20 predicates per C: 7 LE, 10 BETWEEN, 3 equality | 66 predicates: 6 operators at 11 thresholds |
| Timed repetitions | 10 | 5 |
| Warm-up | Correctness pass plus one extra pass | One pass |
| Timed measurements | 2,000 including scans | 2,310 including scans |
| Reported timing | HTTP summary elapsed_ns, converted to ms | Completed query-log query_duration_ms |
| Cache control | Result/condition caches off; warm-up, no forced storage cache eviction | Result cache off; warm-up, no forced storage cache eviction |

> Serialized bitmap payload in Track A measures the component bitmap states
> only. Track B's serialized size is uncompressed table data, including keys and
> serialization. Physical index size is the sum of active MergeTree part bytes.
> Packed theoretical size is N times the bitmap count divided by eight. These
> measures describe different layers and are not interchangeable. Server latency
> includes query processing and storage access; it is not isolated bitmap CPU
> time. The two environments are not a controlled performance comparison.

Use KiB=1024 bytes and MiB=1048576 bytes. Local p95 uses nearest rank; Cloud p95
uses pandas' linear quantile. P95 is a tail percentile, not a confidence interval.
The baseline's zero **additional index** size in Cloud is an accounting convention,
not a zero-byte dataset. Screenshot 28 records a 4,308,018-byte dataset table.
Do not pool all 4,310 observations into one latency distribution.

Sources: local `metadata.json`, `workload.csv`, driver; Cloud `method.txt`, driver,
raw logs, screenshot 1. Actual Cloud invocation: `--reps 5 --warmups 1`, not driver
defaults. The smoke/aborted runs were excluded.

## 11.3 Construction and correctness

> We use least-significant-component-first bases. For bases b0,b1,..., digit i is
> floor(A / product of preceding bases) mod bi. Range bitmap Ri(j) stores row IDs
> with digit i <= j, for j=0,...,bi-2. The final threshold is the universe and is
> implicit; the component bitmap count is sum(bi-1). Track A stores one additional
> shared universe bitmap, which occupied 27 serialized bytes in each index.
>
> For LE(t), the low-order result is combined with each higher component using
> Ri(di-1) OR (Ri(di) AND lower_result), with boundary simplifications. Track A
> evaluates [lo,hi] as LE(hi) AND-NOT LE(lo-1). Track B additionally evaluates all
> six comparison operators, using complements and digit equality where needed.

Show one construction SQL excerpt and the five-reference Cloud example for
`A<=864` from `cloud/sql/clickhouse_experiments.sql` Section 04. Explain that
the references are logical bitmap operands, not measured physical disk reads.
Screenshots 24/25 show both queries returning **865,713**.

> The local benchmark checked 160 initial index-query counts and all 2,000 timed
> answers against native scans. Its expression generator passed 4,400 exhaustive
> threshold checks against exact sets. All 2,310 Cloud benchmark answers matched
> the frequency-derived reference counts and had completed query-log entries.
> During the offline review, the Cloud generator additionally passed 30,000
> value/predicate checks across its five range designs.

Counts are not a row-by-row identity comparison of materialized results. The set
checks independently test translation semantics, without rerunning ClickHouse.
Optional appendix: screenshots 12, 19, 23, 26, 27. No construction screenshot wall.

## 11.4 Track A — Local decomposition benchmark

Include **Table 11.2** below and **Figure 11.1**. Include **Figure 11.2** if space
permits; it explains a result hidden by the pooled median.

| C | Bases, low first | Bitmaps | Payload KiB | Disk KiB | Build wall ms | Median ms | P95 ms |
|---:|---|---:|---:|---:|---:|---:|---:|
|100|<100>|99|1492.3|1170.7|89.826|0.422|0.461|
|100|<10,10>|18|285.8|223.7|21.403|0.552|0.650|
|100|<4,5,5>|11|176.3|137.5|15.765|0.636|0.823|
|100|<2,2,5,5>|10|160.3|125.0|14.188|0.716|0.906|
|1000|<1000>|999|14917.9|11704.6|1019.853|0.922|0.971|
|1000|<25,40>|63|966.3|752.6|59.655|0.553|0.689|
|1000|<10,10,10>|27|428.7|335.4|28.438|0.658|0.869|
|1000|<5,5,5,8>|19|304.5|235.2|23.461|0.711|0.971|

Table note: payload excludes universe; disk includes it and part overhead. Build
wall time includes HTTP/table creation and is **one observation**, not a median.
Scan median/P95: C=100 **0.830/0.897 ms**; C=1000 **0.788/0.873 ms**.
Baseline storage was not measured in Track A; do not add a fabricated zero.

> Among the tested local indexes, <100> had the lowest pooled median at C=100,
> while <25,40> had the lowest at C=1,000. Four-component designs used the least
> storage. Their serialized payloads were smaller than their single-component
> counterparts by factors of 9.31 and 48.99. The fastest observed index medians
> were 1.97 and 1.42 times faster than the corresponding scan medians.
>
> Query mix affected the comparison. At C=1,000, <5,5,5,8> had a lower pooled
> median than the scan (0.711 versus 0.788 ms), but a higher bounded-range median
> (0.861 versus 0.807 ms). The single-component index was also slower than the
> scan in pooled median (0.922 versus 0.788 ms).

Treat wide-table overhead as a possible explanation, not a finding from profiling:
the <1000> table contains 1,000 columns including the universe. Parsing, planning,
reads and deserialization were not isolated. Do not claim a global optimum.

Figure 11.1: [local space–time](figures/fig11_1_local_space_time.pdf).
Caption: “Track A: active index part size and pooled median server latency for
four decompositions at each cardinality. Dashed lines show scan medians; storage
uses a logarithmic axis. Each index median summarizes 200 timed executions.”

Figure 11.2: [local predicate medians](figures/fig11_2_local_predicates.pdf).
Caption: “Track A: median server latency by predicate family. Bounded-range
performance differs from the pooled workload ranking.”

Sources: `code/clickhouse_range_benchmark/results/{storage,summary,summary_by_kind}.csv`.

## 11.5 Track B — Cloud storage and query performance

Include **Table 11.3**, **Figure 11.3** and **Figure 11.4**. Figure 11.5 is optional.
The equality workload includes `=` and `!=`, with 110 timings per design; the
range workload includes `<`, `<=`, `>`, `>=`, with 220 timings per design.

| Design | Bitmaps | Packed MiB | Serialized MiB | Physical MiB | Equality median/P95 ms | Range median/P95 ms |
|---|---:|---:|---:|---:|---|---|
| Numeric scan |0|—|—|0 additional|5 / 6|5 / 6|
| Equality <1000> |1000|119.2093|2.0437|2.0422|7 / 7.55|11 / 13|
| Range <1000> |999|119.0901|118.1517|14.8808|11 / 20|10 / 16.10|
| Range <32,32> |62|7.3910|7.4698|3.9619|17 / 17.55|16 / 18|
| Range <10,10,10> |27|3.2187|3.3549|2.5674|11.5 / 13|11 / 13|
| Range <5,6,6,6> |19|2.2650|2.3681|1.9165|11 / 12.55|11 / 12|
| Binary, ten bases of 2 |10|1.1921|1.2514|1.1955|11 / 12|11 / 12|

> Across the tested Cloud range designs, decomposition reduced the number of
> component bitmaps from 999 to 10 and physical index storage from 14.8808 to
> 1.1955 MiB, a 91.97% reduction. The equality index occupied 2.0422 MiB, about
> 98.29% below its packed theoretical size. This difference includes sparse bitmap
> representation and storage compression; it is not solely an outer-codec gain.
>
> The numeric scan had the lowest median latency for both workloads (5 ms).
> Among explicit bitmap indexes, equality was fastest for the equality workload
> (7 ms), while single-component range encoding was fastest for the range workload
> (10 ms). Binary was smallest and had 11 ms median latency for both workloads.
> The two-component <32,32> candidate was dominated by smaller and faster tested
> bitmap configurations.

> The bitmap-only nondominated sets were {binary, equality} for the equality
> workload and {binary, single-component range} for the range workload. Including
> the numeric baseline, the scan dominated the explicit indexes in the selected
> additional-index-storage/median-latency objectives. This does not account for
> every potential query, total deployment cost or different data sizes.

State that boundary cases simplified to constants remain in the workload. The
single-component range index used 12.45 times the binary index's disk space for
a 1 ms lower range-workload median; no significance test establishes that gap.
Do not claim the Cloud result disproves the paper's knee theorem.

Figure 11.3: [storage comparison](figures/fig11_3_cloud_storage.pdf).
Caption: “Track B: packed theoretical bits, serialized table data and active
index-part storage. Logarithmic MiB axis; shared base-table storage is excluded.”

Figure 11.4: [Cloud space–time](figures/fig11_4_cloud_space_time.pdf).
Caption: “Track B: additional physical index storage versus median query-log
latency, separated by workload. Dashed horizontal lines show the numeric scan;
dotted segments connect nondominated tested bitmap designs, not a fitted optimum.”

Optional Figure 11.5: [Cloud predicate medians](figures/fig11_5_cloud_predicates.pdf).
Appendix: [latency distributions](figures/appendix_cloud_latency_distribution.pdf).
Preserve the five original Cloud PNGs in the repository; use these regenerated
versions for readable labels. `log_ms` in the source is milliseconds from a log,
not a logarithm. Source: `cloud/results/final_reduced/`.

Optional appendix resource table: [cloud_resource_summary.csv](cloud_resource_summary.csv)
reports workload-specific median logical rows/bytes and median/p95 query-log
memory, recomputed from all completed logs. For example, the range workload's
scan median reads 1,000,000 rows and 4,000,000 logical bytes; binary reads 10
bitmap-table rows and 1,770 logical bytes, yet has higher median latency (11
versus 5 ms). These counters do not isolate physical I/O or bitmap allocation.
Keep this separate from the small native experiment and from index disk storage.

## 11.6 Track C — Native text index and direct reading

> We represented each attribute value as one token, such as v500, and explicitly
> declared a native text index. For this tokenization, the token-to-row-position
> mapping resembles single-component equality encoding. It does not demonstrate
> automatic range encoding or mixed-radix decomposition. ClickHouse's documented
> text-index design maps tokens to posting lists and can use Roaring representation
> for larger posting lists; this is implementation context rather than an
> inspection of our index's serialized files.

Cite [ClickHouse's text-index architecture](https://clickhouse.com/blog/clickhouse-full-text-search-object-storage).
Keep version differences in mind; do not infer every current implementation detail
for the observed 26.6 server from master documentation.

> The recorded native index contained 2,147,807 compressed data bytes and 150
> mark bytes. The manual equality table contained 2,141,077 compressed data bytes,
> a difference of 6,730 bytes (0.31%). The similar sizes do not establish identical
> file formats or equivalent total overhead. Native equality returned 971 rows;
> native OR for v500/v501 and numeric IN(500,501) both returned 2,009 rows.

Include one main screenshot figure using [39.png](../../../clickhouse_screenshots/39.png),
with [40.png](../../../clickhouse_screenshots/40.png) as a second panel if space allows.
Focus the report crop on EXPLAIN output. Caption: “Native text-index plan with
direct reading enabled. The original token predicate is replaced by an
optimizer-generated UInt8 input. Index selection shows idx_token and 122/122
data granules; direct reading need not reduce the logical row count.”

Include **Table 11.4**, transcribed from screenshot 46:

| Mode | Duration ms | Rows read | Logical read bytes | Query-log memory bytes |
|---|---:|---:|---:|---:|
| Index disabled |12|1,000,000|6,889,999|20,210,470|
| Index enabled, direct reading disabled |13|1,000,000|6,889,999|18,675,328|
| Direct reading enabled |4|1,000,000|1,000,000|4,980,527|

> In these recorded executions, direct reading reduced duration from 12 to 4 ms,
> logical read bytes by 85.49% and reported query memory by 75.36% relative to
> index-disabled execution. The generated UInt8 filter is consistent with one
> logical byte per row. These are three individual executions, not repeated
> medians, and logical read bytes are not measured physical disk traffic.

Screenshot 47 shows one posting-list read and one postings-cache miss for each
indexed mode, with token/header cache hits. Direct-on reader time was 407 µs;
granule-read counters were 107 µs on and 80 µs off. Do not describe fewer posting
reads as the mechanism for this direct-read comparison: both modes report one.

Metadata/EXPLAIN report index granularity 100,000,000 although the supplied SQL
reconstruction requests 1. Disclose the mismatch; its cause was not established.
Do not confuse it with 122 data granules. Sources and transcription status:
[evidence manifest](EVIDENCE_MANIFEST.md), `cloud/results/native/`.

## 11.7 Posting-list caching and connection to Section 10

Include **Table 11.5**, transcribed from screenshot 49; no extra bar chart needed.

| Observed condition | Duration ms | Cache hits | Cache misses | Posting reads | Reader µs |
|---|---:|---:|---:|---:|---:|
| Cache enabled, miss |6|0|1|1|388|
| Cache enabled, hit |4|1|0|0|350|
| Cache disabled |5|0|1|1|434|
| Cache disabled |4|0|1|1|380|

> The observed cache hit eliminated a repeated posting-list read: the counter
> changed from one to zero. Both cache-disabled executions recorded one read.
> This illustrates reuse analogous to bitmap buffering in Section 10. Four
> records do not establish a reliable latency speedup or validate the paper's
> buffer-allocation algorithm.

Keep screenshot 49 and profile-event screenshots in the repository/appendix.
The query-log lookup's own elapsed time is not the indexed query's duration.

## 11.8 Joint findings and limitations

Use a short interpretation paragraph and, if useful, **Table 11.6**:

| Paper concept | Supported observation | Claim to avoid |
|---|---|---|
| Base decomposition | More components reduced storage among tested range designs in both tracks | Every added component universally reduces latency |
| Space/time choice | Local C=1000 favored two components for time; Cloud binary minimized storage | Globally optimal bases or a measured theoretical knee |
| Compression | Packed, serialized and physical sizes differed substantially | All savings came from the outer compression codec |
| Native equality-like mapping | Token postings support direct filtering in this experiment | ClickHouse automatically selected range decomposition |
| Buffering | A cache hit avoided one repeated posting-list read | Reliable speedup or validation of the allocation algorithm |

> The experiments show a storage–latency trade-off among explicitly chosen bitmap
> designs. Decomposition reduced range-index storage in both benchmarks, while
> latency rankings depended on query mix and implementation. Native text-index
> evidence additionally shows direct filtering and posting-list reuse. The
> analytical model is useful for selecting candidate designs, but these results
> do not establish universal optimality in ClickHouse.

Explicit limits: one row count per track; different versions, distributions,
layouts, thread caps, predicates and timing precision; no controlled cold-cache
comparison, exhaustive base search, confidence intervals, isolated CPU/physical
I/O profile or matched local-versus-Cloud experiment. Local construction times
are single observations and local peak memory was not measured. Native evidence
is a small set of screenshot-backed executions, not the repeated Cloud workload.
The cause of the Cloud two-component slowdown was not isolated. No inference that
network caused the local/Cloud latency difference is justified by these server times.

## Final placement and repository checklist

- Main figures: local trade-off, Cloud storage, Cloud space–time, native EXPLAIN.
  Add local predicate plot if possible; Cloud predicate plot is optional.
- Main tables: setup, local results, Cloud results, native direct-read modes,
  cache counters. Joint-concept table is optional if prose is shorter.
- Appendix/repository: latency distributions, original five Cloud plots, all raw
  samples, SQL, drivers, validation and supporting screenshots.
- Excluded from the new commit: ZIP, .venv, macOS metadata, deterministic raw
  datasets, smoke/aborted results, superseded Cloud driver, temporary server files
  and unrelated existing tmp/ contents.
- Preserve original final-run CSV/PNG/SQL archives. Distinguish extracted local
  SQL from the supplied reconstructed Cloud script; neither was replayed here.
- Cite artifact paths or commit permalinks in captions. Do not use an old plan's
  “not generated yet” notes: figures and the evidence manifest now exist.
