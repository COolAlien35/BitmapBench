# Section 11 — Bitmap Index Design and Evaluation in ClickHouse

## Editorial decision

Combine both completed investigations in one chapter, using three clearly identified tracks: A — local range-decomposition benchmark (friend); B — Cloud explicit bitmap benchmark; C — Cloud native text-index investigation. Do not concatenate the two old plans or pool their timings. Aim for 6–8 pages, adjusting to the existing report format. Keep the earlier paper reproduction chapters intact; put Section 11 before the conclusion. Use short student-style paragraphs, exact observations, and captions that identify the experiment. Use this plan with `SECTION11_REPORT_PLAN.md` (local) and `Section_11_ClickHouse_Report_Plan.md` (Cloud) as detailed evidence inventories.

Evidence status: Cloud summary.csv, pareto.csv and screenshots were available and inspected. Local results below are transcribed from the friend's supplied plan, which states that they were checked against its CSVs; the underlying local CSVs, code and logs were not independently available for this synthesis. Verify those files before final submission. No new server run or GitHub update was performed.

## 11.1 Objective and scope

Suggested wording: We extended the paper's bitmap index design framework to ClickHouse using two complementary experiments. First, we evaluated range-encoded decompositions at two cardinalities on a local server. We then compared equality and range encodings, including binary decomposition, on a larger Cloud dataset. Finally, we inspected a native ClickHouse text index to understand how a modern database constructs and evaluates compressed row-position sets.

Distinguish the manually selected bases and SQL-created bitmap states from the native text index, which ClickHouse constructs automatically after an explicit index declaration. Neither benchmark establishes automatic mixed-radix selection.

## 11.2 Experimental setup

| Item | A: Local | B: Cloud |
|---|---|---|
| ClickHouse | 26.12.1.1347, master development build | 26.6.1.2455, Cloud |
| N | 100,000 per cardinality | 1,000,000 |
| C | 100, 1000 | 1000 |
| Distribution | Exactly balanced; hash-permuted IDs | Approximately uniform, deterministic |
| Layout | One row, one bitmap column per threshold, one shared universe bitmap | One row per stored bitmap state; component/value keys where applicable |
| Query threads | 1 | max_threads=4 (cap) |
| Workload | 7 LE, 10 BETWEEN, 3 EQ per C | =, !=, <, <=, >, >= at 11 thresholds |
| Timed repeats | 10 | 5, after one warm-up |
| Timed queries | 2,000 (200 per design including baseline, per C) | 2,310 (330 per design including baseline) |
| Timing | HTTP X-ClickHouse-Summary elapsed_ns converted to ms | system.query_log query_duration_ms |
| Cache | Result and condition caches disabled | Result cache disabled |

Both used randomized/interleaved execution and correctness checks. Neither forced a controlled cold-cache condition. Keep local and Cloud baselines separate. Do not invent CPU/RAM/OS details. Do not describe 4,310 measurements as a homogeneous sample; they are two separate workloads. The Cloud smoke test (168 queries) and aborted full run are not final results.

## 11.3 Bitmap construction and correctness (shared explanation)

Define base order consistently: use least-significant digit first, with d_i = floor(A / product of preceding bases) mod b_i. For range encoding, R_i(j) is the set of row IDs whose digit is <= j; j ranges from 0 to b_i-2. Number of component bitmaps = sum(b_i-1). The maximum threshold is implicitly the universe. Local stores a shared universe separately (27 serialized bytes); Cloud does not store it as an extra index bitmap in these tables. Packed theoretical space = N * bitmap count / 8. Equality single component uses C bitmaps.

IMPORTANT notation: friend's bases already use least-significant first. Our original Cloud plan writes most-significant first: convert its <6,6,6,5> to <5,6,6,6> if using the unified low-first convention. Do not change the actual decomposition. Products can exceed C for Cloud bases, whereas local tested bases multiply exactly to C.

Local uses groupBitmapIfState and CAST normalization in a wide table; Cloud uses groupBitmapState grouped by attribute/digit and cumulative groupBitmapMergeState, with binary states for digit zero. Both use AggregateFunction(groupBitmap, UInt32). Show one short SQL example, not entire scripts. Cloud optimized example A<=864: R3(7) OR [R3(8) AND (R2(5) OR (R2(6) AND R1(4)))], five logical references, four Boolean operations. Result 865,713, equal to scan. A=500 gives 971; A<=500 gives 501,088. Local bounded ranges use LE(hi) AND-NOT LE(lo-1), with boundary simplifications. Local plan reports 160 initial count matches, all 2,000 timed results checked, and 4,400 exhaustive threshold-expression checks. Cloud final driver checks every measured result against its frequency-based reference. Counts are not a row-by-row identity test. Logical references are not physical disk reads.

## 11.4 Track A — Local decomposition benchmark

Use a single compact table; include build time because this is unique to the local experiment. Values from friend's plan. Payload excludes shared universe; disk includes it and overhead. Units KiB=1024 bytes; all latency in ms.

| C | Bases (low first) | Bitmaps | Payload KiB | Disk KiB | Build wall ms | Median ms | P95 ms |
|---:|---|---:|---:|---:|---:|---:|---:|
|100|<100>|99|1492.3|1170.7|89.826|0.422|0.461|
|100|<10,10>|18|285.8|223.7|21.403|0.552|0.650|
|100|<4,5,5>|11|176.3|137.5|15.765|0.636|0.823|
|100|<2,2,5,5>|10|160.3|125.0|14.188|0.716|0.906|
|1000|<1000>|999|14917.9|11704.6|1019.853|0.922|0.971|
|1000|<25,40>|63|966.3|752.6|59.655|0.553|0.689|
|1000|<10,10,10>|27|428.7|335.4|28.438|0.658|0.869|
|1000|<5,5,5,8>|19|304.5|235.2|23.461|0.711|0.971|

Scan baseline median/P95: C=100 0.830/0.897 ms; C=1000 0.788/0.873 ms. No measured baseline storage; do not label it as a zero-size measured table. Build wall time includes table creation and HTTP, one measurement per design, not a median.

Report wording: At C=100 the single-component design was fastest (0.422 ms), while at C=1000 the two-component design was fastest (0.553 ms). Four-component designs occupied the least space among the tested local designs. Their serialized payloads were approximately 9.31 and 48.99 times smaller than single-component payloads (i.e. single-component/four-component ratios). The fastest observed median was approximately 1.97x and 1.42x faster than the corresponding scan median, respectively. At C=1000, the single-component design was slower than the scan (0.922 vs 0.788 ms). The four-component design was faster in pooled median (0.711 vs 0.788 ms) but slower for bounded ranges (0.861 vs 0.807 ms), showing workload dependence. Construction wall time decreased from 89.826 to 14.188 ms and from 1019.853 to 23.461 ms; these are single observations.

Main figure A1 (must generate): two panels, C=100 and 1000, plot physical index disk KiB versus pooled median server ms; log storage axis; label all four designs; horizontal scan baseline line. This changes the friend's proposed payload x-axis to physical storage for consistency with Cloud plots; label explicitly. No baseline point with invented storage. No fitted knee. Source storage.csv + summary.csv. Main figure A2 (if room, recommended): grouped LE/BETWEEN/EQ median bars for each C including baseline, from summary_by_kind.csv. Local storage-only and build-time figures can be repository/appendix figures since the main table already covers them. Local plots have not yet been generated per friend's plan; generate from actual CSVs, not guesses from rounded table.

## 11.5 Track B — Cloud storage, compression and query performance

Combine storage and timing in a compact table. Use median/P95 grouped by workload. Equality group = and !=; range group four inequalities. 110 equality and 220 range samples per design. Storage is additional active-part size (base table 4.1084 MiB retained). The pre-compression serialized column measure includes table serialization/keys and is not identical to local component-only payload.

| Design | Bitmaps | Packed MiB | Serialized MiB | Physical MiB | EQ median/P95 ms | Range median/P95 ms |
|---|---:|---:|---:|---:|---|---|
| Numeric scan | 0 | — | — | 0 additional | 5 / 6 | 5 / 6 |
| Equality <1000> |1000|119.2093|2.0437|2.0422|7 / 7.55|11 / 13|
| Range <1000> |999|119.0901|118.1517|14.8808|11 / 20|10 / 16.1|
| Range <32,32> |62|7.3910|7.4698|3.9619|17 / 17.55|16 / 18|
| Range <10,10,10> |27|3.2187|3.3549|2.5674|11.5 / 13|11 / 13|
| Range <5,6,6,6> low-first |19|2.2650|2.3681|1.9165|11 / 12.55|11 / 12|
| Binary, ten components |10|1.1921|1.2514|1.1955|11 / 12|11 / 12|

Source: final Cloud summary.csv. Keep exact bytes from original Cloud plan/storage.csv. Report wording: Range decomposition reduced bitmap count from 999 to 10 and physical storage by 91.97%, from 14.8808 to 1.1955 MiB. Equality occupied 2.0422 MiB, 98.29% below its packed size, consistent with sparse representation. Near-half-dense binary bitmaps occupied approximately their packed size. Both bitmap representation and outer compression affect actual storage. Among explicit bitmap indexes, equality was fastest for equality predicates (7 ms) and single-component range for range predicates (10 ms). The numeric scan achieved 5 ms for both. Binary was smallest among tested designs and had P95 of 12 ms for both workloads.

Main figure B1: compression.png (provided compression.webp), log storage axis, packed/serialized/physical. Main figure B2: space_time_equality.png and space_time_range.png, two panels if possible. Bitmap-only Pareto frontiers: EQ binary and equality; range binary and range_1. Including baseline, numeric scan dominates all explicit designs for both workloads in additional-space/median-time objectives. Single range uses 12.45x binary space for 1 ms lower median range time. The tested two-component candidate is dominated in both. Do not claim a formal knee was measured or theorem disproved. Fix overlapping labels and change `log_ms` to `Server-side query latency (ms)` (not logarithm). Main figure B3 optional: predicates.png; latency_distribution.png in appendix/repo. Preserve originals and source CSVs.

## 11.6 Track C — Native ClickHouse index and execution

Use native investigation in full, not the friend's numeric scan EXPLAIN as a substitute. Native text table encodes each A as token `v` + decimal A. Explicit `TYPE text(tokenizer='splitByNonAlpha')` index declaration; index built by ClickHouse. Closest paper design for this one-token-per-value experiment is the single-component equality Value-List Index. Documented implementation uses token dictionary, part-local posting lists, and Roaring for larger lists; Roaring partitions row IDs, not attribute values. Do not claim direct inspection of serialized native files or that all ClickHouse queries use bitmaps. Cite ClickHouse engineering documentation and relevant source references from the Cloud plan (prefer version-appropriate references). Native metadata reports 100,000,000 index granularity despite requested 1; distinguish this from 122 selected data granules and avoid inventing a reason.

Native compressed index data 2,147,807 bytes, manual equality compressed table data 2,141,077 bytes; difference 6,730 bytes (0.31%). Native marks 150 bytes. Metric boundaries differ; do not equate formats or full storage overhead. Numeric IN(500,501) and native OR both return 2,009. Native equality returns 971.

| Mode | Query log duration ms | Rows read | Logical read bytes | Memory bytes |
|---|---:|---:|---:|---:|
| Index off |12|1000000|6889999|20210470|
| Direct read off, skip index on |13|1000000|6889999|18675328|
| Direct read on |4|1000000|1000000|4980527|

Report wording: EXPLAIN showed idx_token and 122/122 selected granules. With direct read enabled, the optimizer used a generated UInt8 filter column derived from the text index. This explains the one million logical bytes read, despite processing one million logical rows. In the recorded executions direct read reduced duration from 12 to 4 ms, read bytes by 85.49%, and reported query memory by 75.36% compared with index disabled. These are single executions, not repeated medians or physical disk I/O. Both indexed modes recorded one TextIndexReadPostings event and a postings cache miss, with header/token cache hits. Direct-on TextIndexReaderTotalMicroseconds was 407 µs; granule-read counter was 107 µs vs 80 µs off. No text-index events appeared for the disabled query. One posting-list read resembles one logical equality bitmap access, not necessarily one disk read.

Main evidence C1: cropped EXPLAIN virtual UInt8 and index selection (1.58.04 PM and 1.58.10 PM); if space limited use only UInt8 screenshot and state granules in text. C2 optional: compact three-mode latency/read/memory table above, not a screenshot and duplicate chart. Profile screenshot in GitHub.

## 11.7 Track C continued — Posting-list caching

| Cache condition | Duration ms | Hits | Misses | Posting reads | Reader µs |
|---|---:|---:|---:|---:|---:|
| On, miss |6|0|1|1|388|
| On, hit |4|1|0|0|350|
| Off |5|0|1|1|434|
| Off |4|0|1|1|380|

Report wording: The observed cache hit eliminated a repeated posting-list read (counter 1 to 0). Both disabled-cache executions recorded one read. This demonstrates a mechanism analogous to bitmap buffering in Section 10, but not the paper's allocation algorithm or a reliable latency speedup. Four log records only. Use the table in report, screenshot in repository.

## 11.8 Joint findings, comparison with paper, limitations

| Concept | What both experiments establish |
|---|---|
| Decomposition | Storage decreases with increased component count among tested range designs in both tracks. |
| Space-optimal design | Cloud binary smallest among tested explicit indexes; local four-component smallest among its four choices. |
| Time-optimal design | Local C=100 single component fastest; C=1000 two components fastest. Cloud range_1 fastest explicit range design; numeric scan fastest overall. Different workloads. |
| Two-component knee | Local two-component design is competitive at C=1000; Cloud <32,32> dominated. Neither proves or locates a theoretical knee. |
| Compression | Cloud shows dramatic equality space savings and physical-vs-packed differences. Local does not compare compression algorithms. |
| Native encoding | Token-to-posting-list mapping resembles equality encoding for the tested tokenization. No evidence of automatic mixed-radix selection or native RangeEval-Opt. |
| Buffering | Cloud cache hit eliminates a repeated posting-list read; local has no equivalent controlled cache test. |

Suggested final paragraph: Both experiments showed that component decomposition reduces the storage needed by range-encoded bitmap indexes. However, the latency ranking changed across our workloads and implementations. The local two-component design performed well at cardinality 1000, while the Cloud two-component candidate was dominated by smaller configurations. The native text index also showed how compressed row sets and caching can be used for direct filtering. These results helped us understand why the analytical space–time model is useful for choosing candidates, but physical layout, compression and query execution also matter in a modern database.

Limitations: different server versions, layouts, row counts, distributions, bases, predicate mixes, thread limits and timing precision; no controlled one-factor cross-environment comparison, no exhaustive base search, no isolated bitmap CPU/I/O costs or confidence intervals. Local build times single observations and no local peak RAM. Cloud native direct-read/cache samples limited. No native binary file inspection. Neither can establish universal optimality or causal explanation for R2 slowdown. Do not state that Cloud is slower than local due to network: reported metrics are server-side and the experiments are not matched.

## Figure and screenshot selection (priority)

Main report: A1 local two-panel space–time (generate); B1 Cloud compression; B2 Cloud equality/range space–time paired; C1 native EXPLAIN. Add A2 local predicate-wise and B3 Cloud predicate-wise if space permits. Table local build-time and Cloud P95; keep separate latency boxplots, construction-time plots and duplicate evidence in repo or appendix. Use publication-ready figures, consistent labels, explicit units; no screenshot walls. Main report should cite a relative GitHub evidence directory or stable commit permalink after upload.

Cloud screenshot manifest (all Dec 2 2026, PM, original timestamps):

| Timestamp | Suggested sanitized filename | Content |
|---|---|---|
| 1.32.45 | storage_all_configs.png | All six explicit index sizes |
| 1.23.09 | equality_bitmap_row_ids.png | Cardinality and sample row IDs |
| 1.24.15 | range_bitmap_cardinalities.png | Cumulative range sets |
| 1.28.11 | range_two_bitmap_counts.png | 31+31 states |
| 1.31.25 | range_three_bitmap_counts.png | 9+9+9 states |
| 1.32.09 | range_four_bitmap_counts.png | 19 states |
| 1.32.37 | binary_bitmap_cardinalities.png | Ten dense bitmaps |
| 1.31.39 and 1.31.50 | rangeeval_864.png, scan_864.png | Matching 865,713 counts |
| 1.53.35 | native_index_metadata.png | Index type and compressed size |
| 1.54.52 and 1.55.01 | native_or.png, numeric_in.png | Matching 2,009 counts |
| 1.57.52 | native_text_settings.png | Direct-read and cache settings |
| 1.58.04 | native_explain_virtual_uint8.png | Optimizer-generated UInt8 column (main figure) |
| 1.58.10 | native_explain_granules.png | idx_token and 122/122 granules |
| 2.00.30 | native_direct_read_metrics.png | Three-mode query log results |
| 2.00.43 | native_profile_events.png | Posting reads and caches |
| 2.03.53 | native_cache_hit.png | Cache hit, zero posting reads |

No need to upload credentials dialog (1.39.35), installation/Git errors (1.39.44), empty logs, duplicated screenshots. Crop/redact account names, organization, endpoint, usernames, hostnames, local paths, password fields and secrets before publishing. Inspect full-resolution redactions; keep originals privately. Friend's experiment had no original screenshots; do not label Cloud screenshots as local or replay local screenshots as original. Use local SQL and logs as evidence.

## Combined repository plan

Suggested structure; retain existing directories if needed, do not move/delete existing files merely to match this tree. All planned files must be generated or collected from actual artifacts, not fabricated.

```
BitmapBench/
  clickhouse_experiments/
    README.md                      # overview, A/B/C, reproduction instructions
    local/                         # friend's existing experiment (or link to its directory)
      code/benchmark.py
      code/validate_expressions.py
      code/plot_results.py         # planned
      code/export_report_sql.py    # planned
      sql/                         # organized extraction from executed queries
      results/metadata.json
      results/queries.sql          # preserve original
      results/storage.csv
      results/summary.csv
      results/summary_by_kind.csv
      results/timings.csv
      results/workload.csv
      results/native_explain.txt
      results/validation.txt
      results/figures/             # planned
    cloud/                         # existing Cloud experiment or documented equivalent paths
      test_connection.py
      clickhouse_benchmark_v2.py   # preserve actual executed version
      requirements.txt
      sql/clickhouse_experiments.sql  # reconstructed, not original batch run
      results/final_reduced/       # original complete benchmark output
      results/native/              # exports or screenshot-transcribed CSVs
      evidence/README.md           # screenshot manifest, original timestamps, SQL references
      evidence/*.png               # sanitized Cloud screenshots
    report/Section_11_Combined_Report_Plan.md
```

Local organized SQL: settings, deterministic dataset, all eight index builds, query examples, storage metrics, baseline EXPLAIN, correctness. Keep original queries.sql unchanged. Cloud organized SQL: demo/version optional; million-row dataset; equality and cumulative range builds; binary build; correctness; system.parts metrics; native text DDL+insert; EXPLAIN; direct-read on/off/index off; query log metrics, ProfileEvents and cache toggles. Use companion clickhouse_experiments.sql already reconstructed, review before executing, split optionally. It is not an idempotent script; use fresh schema for reproduction. Never rerun inserts on populated tables blindly. Preserve original benchmark scripts and exact run metadata; use separate output directories for reruns. Cloud missing raw CSVs and method.txt need copying from actual local benchmark result folder. Native CSVs exported if logs remain, otherwise explicitly transcribed from screenshots. Do not create nonexistent repeated native benchmark results. Pin actual dependency versions, gitignore .venv/.env and credentials. Do not commit large deterministic raw datasets. Include link from root README to both tracks and evidence; verify public links after push.

## Before final submission

- Confirm local source CSV values, method metadata, executed SQL and version from friend's repository.
- Generate local figures; fix Cloud label overlap and axes without changing values.
- Use one shared notation and distinguish payload, pre-compression table data, active-part bytes and native index data.
- Keep local mixed-predicate median separate from Cloud equality/range medians; never pool or compare absolute timings as controlled results.
- Include native index evidence and cache counter table, not dozens of screenshots.
- Cite paper, ClickHouse documentation and exact artifact paths; state the code/Cloud version distinction. Update overall conclusion and TOC.
- No additional experiments required for the current scope; optional future matched experiment could isolate layout, cardinality and server configuration.
