-- BitmapBench, Section 11. Reconstructed SQL from the completed investigation.
-- Run each statement individually, in order, ONLY on a fresh empty schema for construction.
-- On the existing populated instance skip sections 1-2 and 6 construction.
-- INSERT is not idempotent. No destructive operations included.
-- Version observed: 26.6.1.2455. This consolidated file has not been rerun.

-- 01: Dataset
CREATE DATABASE IF NOT EXISTS bitmap_research;
SELECT version();
CREATE TABLE bitmap_research.dataset
(row_id UInt32, A UInt32) ENGINE = MergeTree ORDER BY row_id;
INSERT INTO bitmap_research.dataset
SELECT toUInt32(number), toUInt32(cityHash64(number, 42) % 1000)
FROM numbers(1000000);
SELECT count(), uniqExact(row_id), min(row_id), max(row_id), uniqExact(A), min(A), max(A)
FROM bitmap_research.dataset;
SELECT A, count() AS frequency FROM bitmap_research.dataset GROUP BY A ORDER BY A;

-- 02: Explicit bitmap construction
CREATE TABLE bitmap_research.eq_single
(value UInt32, bm AggregateFunction(groupBitmap, UInt32))
ENGINE = MergeTree ORDER BY value;
INSERT INTO bitmap_research.eq_single
SELECT A AS value, groupBitmapState(row_id) AS bm
FROM bitmap_research.dataset GROUP BY A;
CREATE TABLE bitmap_research.range_single
(value UInt32, bm AggregateFunction(groupBitmap, UInt32))
ENGINE = MergeTree ORDER BY value;
INSERT INTO bitmap_research.range_single
SELECT value, cumulative_bm FROM
(SELECT value, groupBitmapMergeState(bm) OVER
 (ORDER BY value ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_bm
 FROM bitmap_research.eq_single) WHERE value < 999;

CREATE TABLE bitmap_research.range_two
(component UInt8, value UInt32, bm AggregateFunction(groupBitmap, UInt32))
ENGINE = MergeTree ORDER BY (component, value);
INSERT INTO bitmap_research.range_two
SELECT component, value, cumulative_bm FROM
(SELECT component, value, groupBitmapMergeState(eq_bm) OVER
 (PARTITION BY component ORDER BY value ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_bm
 FROM
 (SELECT toUInt8(1) AS component, toUInt32(A % 32) AS value,
   groupBitmapState(row_id) AS eq_bm FROM bitmap_research.dataset GROUP BY value
  UNION ALL
  SELECT toUInt8(2) AS component, toUInt32(intDiv(A,32)) AS value,
   groupBitmapState(row_id) AS eq_bm FROM bitmap_research.dataset GROUP BY value))
WHERE value < 31;

CREATE TABLE bitmap_research.range_three
(component UInt8, value UInt32, bm AggregateFunction(groupBitmap, UInt32))
ENGINE = MergeTree ORDER BY (component, value);
INSERT INTO bitmap_research.range_three
SELECT component, value, cumulative_bm FROM
(SELECT component, value, groupBitmapMergeState(eq_bm) OVER
 (PARTITION BY component ORDER BY value ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_bm
 FROM
 (SELECT toUInt8(c+1) AS component,
  toUInt32(intDiv(A,arrayElement([1,10,100],c+1)) % 10) AS value,
  groupBitmapState(row_id) AS eq_bm FROM bitmap_research.dataset
  ARRAY JOIN range(3) AS c GROUP BY component,value)) WHERE value < 9;

CREATE TABLE bitmap_research.range_four
(component UInt8, value UInt32, bm AggregateFunction(groupBitmap, UInt32))
ENGINE = MergeTree ORDER BY (component, value);
INSERT INTO bitmap_research.range_four
SELECT component, value, cumulative_bm FROM
(SELECT component, value, groupBitmapMergeState(eq_bm) OVER
 (PARTITION BY component ORDER BY value ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_bm
 FROM
 (SELECT toUInt8(c+1) AS component,
  toUInt32(intDiv(A,arrayElement([1,5,30,180],c+1)) % arrayElement([5,6,6,6],c+1)) AS value,
  groupBitmapState(row_id) AS eq_bm FROM bitmap_research.dataset
  ARRAY JOIN range(4) AS c GROUP BY component,value))
WHERE value < arrayElement([4,5,5,5],component);

CREATE TABLE bitmap_research.range_binary
(component UInt8, value UInt32, bm AggregateFunction(groupBitmap, UInt32))
ENGINE = MergeTree ORDER BY (component, value);
INSERT INTO bitmap_research.range_binary
SELECT toUInt8(c+1) AS component, toUInt32(0) AS value, groupBitmapState(row_id) AS bm
FROM bitmap_research.dataset ARRAY JOIN range(10) AS c
WHERE bitTest(A,c)=0 GROUP BY component;

-- 03: Construction inspection and validation
SELECT value, bitmapCardinality(bm) AS set_bits,
 arraySlice(bitmapToArray(bm),1,15) AS first_15_row_ids
FROM bitmap_research.eq_single ORDER BY value LIMIT 10;
SELECT value, bitmapCardinality(bm) AS matching_records
FROM bitmap_research.range_single ORDER BY value LIMIT 10;
SELECT component,count() AS bitmap_count,min(value),max(value)
FROM bitmap_research.range_two GROUP BY component ORDER BY component;
SELECT component,count() AS bitmap_count FROM bitmap_research.range_three GROUP BY component ORDER BY component;
SELECT component,count() AS bitmap_count FROM bitmap_research.range_four GROUP BY component ORDER BY component;
SELECT component,value,bitmapCardinality(bm) AS set_bits FROM bitmap_research.range_binary ORDER BY component;

-- 04: Representative predicates and execution plans (preliminary/manual tests)
SELECT count() FROM bitmap_research.dataset WHERE A=500 SETTINGS use_query_cache=0,log_comment='BB_baseline_equality';
SELECT count() FROM bitmap_research.dataset WHERE A<=500 SETTINGS use_query_cache=0,log_comment='BB_baseline_range';
EXPLAIN indexes=1 SELECT count() FROM bitmap_research.dataset WHERE A<=500;
EXPLAIN PIPELINE SELECT count() FROM bitmap_research.dataset WHERE A=500;
SELECT bitmapCardinality(bm) FROM bitmap_research.eq_single WHERE value=500 SETTINGS use_query_cache=0,log_comment='BB_E1_equality';
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value<=500 SETTINGS use_query_cache=0,log_comment='BB_E1_range';
SELECT bitmapCardinality(bm) FROM bitmap_research.range_single WHERE value=500 SETTINGS use_query_cache=0,log_comment='BB_R1_range';
SELECT bitmapAndnotCardinality(
 (SELECT bm FROM bitmap_research.range_single WHERE value=500),
 (SELECT bm FROM bitmap_research.range_single WHERE value=499))
 SETTINGS use_query_cache=0,log_comment='BB_R1_equality';
SELECT bitmapOrCardinality(
 (SELECT bm FROM bitmap_research.range_two WHERE component=2 AND value=14),
 bitmapAnd((SELECT bm FROM bitmap_research.range_two WHERE component=2 AND value=15),
 (SELECT bm FROM bitmap_research.range_two WHERE component=1 AND value=20)))
 SETTINGS use_query_cache=0,log_comment='BB_R3_range';
SELECT bitmapAndCardinality(
 bitmapAndnot((SELECT bm FROM bitmap_research.range_two WHERE component=1 AND value=20),
 (SELECT bm FROM bitmap_research.range_two WHERE component=1 AND value=19)),
 bitmapAndnot((SELECT bm FROM bitmap_research.range_two WHERE component=2 AND value=15),
 (SELECT bm FROM bitmap_research.range_two WHERE component=2 AND value=14)))
 SETTINGS use_query_cache=0,log_comment='BB_R3_equality';
SELECT bitmapOrCardinality(r37,bitmapAnd(r38,bitmapOr(r25,bitmapAnd(r26,r14)))) AS matching_records
FROM (SELECT anyIf(bm,component=3 AND value=7) AS r37,
 anyIf(bm,component=3 AND value=8) AS r38,
 anyIf(bm,component=2 AND value=5) AS r25,
 anyIf(bm,component=2 AND value=6) AS r26,
 anyIf(bm,component=1 AND value=4) AS r14
 FROM bitmap_research.range_three WHERE (component,value) IN ((3,7),(3,8),(2,5),(2,6),(1,4)))
SETTINGS use_query_cache=0,log_comment='BB_R4_range_864';
SELECT count() FROM bitmap_research.dataset WHERE A<=864;
-- All six predicates for arbitrary bases, including binary/four-component and boundary handling:
-- use the preserved clickhouse_benchmark_v2.py driver, not these preliminary timings.

-- 05: Storage (exclude demo and native_text to reproduce explicit benchmark)
SELECT table,sum(rows) AS stored_rows,sum(data_compressed_bytes) AS compressed_bytes,
 sum(data_uncompressed_bytes) AS uncompressed_bytes,sum(bytes_on_disk) AS total_bytes,
 round(sum(bytes_on_disk)/1048576,4) AS total_MiB
FROM system.parts WHERE database='bitmap_research' AND active
 AND table IN ('dataset','eq_single','range_single','range_two','range_three','range_four','range_binary')
GROUP BY table ORDER BY table;

-- 06: Native text index construction (skip CREATE/INSERT if already exists)
CREATE TABLE bitmap_research.native_text
(row_id UInt32,A UInt32,token String,
 INDEX idx_token token TYPE text(tokenizer='splitByNonAlpha') GRANULARITY 1)
ENGINE = MergeTree ORDER BY row_id;
INSERT INTO bitmap_research.native_text
SELECT row_id,A,concat('v',toString(A)) FROM bitmap_research.dataset;
SHOW CREATE TABLE bitmap_research.native_text;
SELECT * FROM system.data_skipping_indices WHERE database='bitmap_research' AND table='native_text';
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500') SETTINGS use_query_cache=0;
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500') OR hasToken(token,'v501') SETTINGS use_query_cache=0;
SELECT count() FROM bitmap_research.dataset WHERE A IN (500,501);
EXPLAIN indexes=1 SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500');
EXPLAIN PIPELINE SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500');
SELECT name,value,description FROM system.settings WHERE name LIKE '%text_index%' OR name='use_skip_indexes_on_data_read' ORDER BY name;
EXPLAIN actions=1,indexes=1 SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500')
SETTINGS query_plan_direct_read_from_text_index=1,use_query_cache=0;

-- 07: Direct-read comparison, same text table and predicate
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500')
SETTINGS query_plan_direct_read_from_text_index=1,use_skip_indexes=1,use_query_cache=0,log_comment='native_direct_on';
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500')
SETTINGS query_plan_direct_read_from_text_index=0,use_skip_indexes=1,use_query_cache=0,log_comment='native_direct_off';
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500')
SETTINGS query_plan_direct_read_from_text_index=0,use_skip_indexes=0,use_query_cache=0,log_comment='native_index_off';

-- 08: Logs; flush is optional, permission dependent. Logs are asynchronous.
SYSTEM FLUSH LOGS;
SELECT event_time,query_id,log_comment,query_duration_ms,read_rows,read_bytes,memory_usage
FROM clusterAllReplicas('default',system.query_log)
WHERE type='QueryFinish' AND is_initial_query=1 AND log_comment IN ('native_direct_on','native_direct_off','native_index_off')
ORDER BY event_time DESC;
SELECT query_id,log_comment,event.1 AS metric,event.2 AS metric_value
FROM clusterAllReplicas('default',system.query_log)
ARRAY JOIN arrayZip(mapKeys(ProfileEvents),mapValues(ProfileEvents)) AS event
WHERE type='QueryFinish' AND is_initial_query=1 AND log_comment IN ('native_direct_on','native_direct_off','native_index_off')
AND positionCaseInsensitive(event.1,'TextIndex')>0 ORDER BY log_comment,query_id,metric;

-- 09: Posting-list cache experiment (repeat/interleave manually if desired).
-- The report uses only the four observed completed log rows, not a new run.
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500')
SETTINGS query_plan_direct_read_from_text_index=1,use_skip_indexes=1,use_text_index_postings_cache=1,
 use_query_cache=0,log_queries=1,log_queries_probability=1,log_comment='native_cache_on';
SELECT count() FROM bitmap_research.native_text WHERE hasToken(token,'v500')
SETTINGS query_plan_direct_read_from_text_index=1,use_skip_indexes=1,use_text_index_postings_cache=0,
 use_query_cache=0,log_queries=1,log_queries_probability=1,log_comment='native_cache_off';
-- SYSTEM FLUSH LOGS ON CLUSTER default; -- optional, only if authorized
SYSTEM FLUSH LOGS;
SELECT event_time,hostname AS server,query_id,log_comment,query_duration_ms,
 ProfileEvents['TextIndexPostingsCacheHits'] AS cache_hits,
 ProfileEvents['TextIndexPostingsCacheMisses'] AS cache_misses,
 ProfileEvents['TextIndexReadPostings'] AS posting_reads,
 ProfileEvents['TextIndexReaderTotalMicroseconds'] AS reader_us
FROM clusterAllReplicas('default',system.query_log)
WHERE type='QueryFinish' AND is_initial_query=1 AND log_comment IN ('native_cache_on','native_cache_off')
ORDER BY event_time DESC;
-- Repeated experiments with the same log_comment include prior runs. Use a unique tag or filter by query_id/date for new experiments.
