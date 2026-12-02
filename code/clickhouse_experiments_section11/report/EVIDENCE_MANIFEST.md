# Section 11 evidence manifest

## Provenance

Original screenshots are already tracked in `clickhouse_screenshots/` from commit
`c480d232df9fa1c423f2dc9594388d79f6370a32`. They were inspected in this review.
Numbered names below refer to that directory, not ZIP contents. No replay
screenshots or synthetic screenshots were created.

Native CSV files in `../cloud/results/native/` are manual transcriptions of visible
cells, with a source screenshot column. They are not raw query-log exports.
Truncated server names and timestamps were intentionally not reconstructed.
Screenshot row order is preserved in the cache CSV; it is reverse chronological.

## Use in the report

| Screenshot(s) | Evidence | Report use |
|---|---|---|
| [1](../../../clickhouse_screenshots/1.png) | Cloud version 26.6.1.2455 | Setup citation; no full screenshot needed |
| [8](../../../clickhouse_screenshots/8.png), [9](../../../clickhouse_screenshots/9.png) | Scan counts: A=500 gives 971; A<=500 gives 501,088 | Correctness example |
| 11–17 | Equality bitmap construction and cumulative range states | Optional appendix |
| 19, 23, 26, 27 | Two-, three-, four-component and binary state counts | Construction support |
| [24](../../../clickhouse_screenshots/24.png), [25](../../../clickhouse_screenshots/25.png) | Bitmap and scan A<=864 both return 865,713 | One paired example if needed |
| [28](../../../clickhouse_screenshots/28.png) | All index table sizes and raw dataset size | Storage cross-check, not timing evidence |
| [29](../../../clickhouse_screenshots/29.png) | Native text index metadata; compressed bytes 2,147,807; marks 150; granularity 100,000,000 | Native storage paragraph |
| 30, 34–36 | Native count 971; native OR and numeric IN both 2,009 | Native correctness support |
| [38](../../../clickhouse_screenshots/38.png) | Text-index settings | Appendix |
| [39](../../../clickhouse_screenshots/39.png) | Optimizer-generated UInt8 input, original hasToken filter removed | Main native evidence figure |
| [40](../../../clickhouse_screenshots/40.png) | idx_token, 122/122 selected data granules | Adjacent text or second crop of main figure |
| 41–43 | Direct-on, direct-off and index-off executions | Appendix |
| [46](../../../clickhouse_screenshots/46.png) | Three-mode query-log duration, rows, bytes, memory | Transcribed main table |
| [47](../../../clickhouse_screenshots/47.png) | Text-index profile events for indexed modes | Mechanism discussion; appendix image |
| [49](../../../clickhouse_screenshots/49.png) | Four cache records: miss/hit/disabled reads | Transcribed main table |

Do not use the elapsed time of the SQL query that *reads system.query_log* as the
timing of the indexed query. Use the query_duration_ms values in its result table.
Similarly, the elapsed time of EXPLAIN is not predicate execution latency.

Screenshots 2–7 are preliminary demo/empty-log evidence, 37 is a terminal result
summary duplicating the final CSV, and 48 has no records. Leave them out of the
main report. Existing screenshots include application navigation and user/service
identifiers; use a cropped query/result region for a report figure. No credentials
from screenshots are copied into the new source or transcribed tables.

## Native transcriptions and boundaries

- `direct_read_transcribed.csv`: screenshot 46, three single executions.
- `cache_transcribed.csv`: screenshot 49, four single executions.
- `index_metadata_transcribed.csv`: screenshot 29; native index data and marks,
  not full native_text table bytes.
- `profile_events_transcribed.csv`: all 11 visible rows of screenshot 47. There
  are no visible rows for index-off; this does not supply its complete event map.

The supplied reconstruction requests GRANULARITY 1, while screenshots 29 and 40
report 100,000,000. Record both observations; do not invent an explanation. The
122 selected data granules are a different quantity.
