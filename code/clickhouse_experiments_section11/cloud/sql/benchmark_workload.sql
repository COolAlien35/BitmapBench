-- Reconstructed from the preserved v2 driver; not an original SQL capture.
-- One instance per design/operator/threshold (462 cases).
-- Original execution order was randomized; warm-ups and repetitions are omitted.
-- Tables must already exist. Original per-query log_comment was run-specific.

-- baseline: A = 0
SELECT count() FROM bitmap_research.dataset WHERE A = 0 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 1
SELECT count() FROM bitmap_research.dataset WHERE A = 1 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 50
SELECT count() FROM bitmap_research.dataset WHERE A = 50 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 100
SELECT count() FROM bitmap_research.dataset WHERE A = 100 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 250
SELECT count() FROM bitmap_research.dataset WHERE A = 250 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 500
SELECT count() FROM bitmap_research.dataset WHERE A = 500 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 750
SELECT count() FROM bitmap_research.dataset WHERE A = 750 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 864
SELECT count() FROM bitmap_research.dataset WHERE A = 864 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 900
SELECT count() FROM bitmap_research.dataset WHERE A = 900 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 998
SELECT count() FROM bitmap_research.dataset WHERE A = 998 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A = 999
SELECT count() FROM bitmap_research.dataset WHERE A = 999 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 0
SELECT count() FROM bitmap_research.dataset WHERE A != 0 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 1
SELECT count() FROM bitmap_research.dataset WHERE A != 1 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 50
SELECT count() FROM bitmap_research.dataset WHERE A != 50 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 100
SELECT count() FROM bitmap_research.dataset WHERE A != 100 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 250
SELECT count() FROM bitmap_research.dataset WHERE A != 250 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 500
SELECT count() FROM bitmap_research.dataset WHERE A != 500 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 750
SELECT count() FROM bitmap_research.dataset WHERE A != 750 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 864
SELECT count() FROM bitmap_research.dataset WHERE A != 864 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 900
SELECT count() FROM bitmap_research.dataset WHERE A != 900 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 998
SELECT count() FROM bitmap_research.dataset WHERE A != 998 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A != 999
SELECT count() FROM bitmap_research.dataset WHERE A != 999 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 0
SELECT count() FROM bitmap_research.dataset WHERE A <= 0 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 1
SELECT count() FROM bitmap_research.dataset WHERE A <= 1 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 50
SELECT count() FROM bitmap_research.dataset WHERE A <= 50 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 100
SELECT count() FROM bitmap_research.dataset WHERE A <= 100 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 250
SELECT count() FROM bitmap_research.dataset WHERE A <= 250 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 500
SELECT count() FROM bitmap_research.dataset WHERE A <= 500 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 750
SELECT count() FROM bitmap_research.dataset WHERE A <= 750 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 864
SELECT count() FROM bitmap_research.dataset WHERE A <= 864 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 900
SELECT count() FROM bitmap_research.dataset WHERE A <= 900 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 998
SELECT count() FROM bitmap_research.dataset WHERE A <= 998 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A <= 999
SELECT count() FROM bitmap_research.dataset WHERE A <= 999 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 0
SELECT count() FROM bitmap_research.dataset WHERE A >= 0 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 1
SELECT count() FROM bitmap_research.dataset WHERE A >= 1 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 50
SELECT count() FROM bitmap_research.dataset WHERE A >= 50 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 100
SELECT count() FROM bitmap_research.dataset WHERE A >= 100 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 250
SELECT count() FROM bitmap_research.dataset WHERE A >= 250 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 500
SELECT count() FROM bitmap_research.dataset WHERE A >= 500 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 750
SELECT count() FROM bitmap_research.dataset WHERE A >= 750 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 864
SELECT count() FROM bitmap_research.dataset WHERE A >= 864 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 900
SELECT count() FROM bitmap_research.dataset WHERE A >= 900 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 998
SELECT count() FROM bitmap_research.dataset WHERE A >= 998 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A >= 999
SELECT count() FROM bitmap_research.dataset WHERE A >= 999 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 0
SELECT count() FROM bitmap_research.dataset WHERE A < 0 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 1
SELECT count() FROM bitmap_research.dataset WHERE A < 1 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 50
SELECT count() FROM bitmap_research.dataset WHERE A < 50 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 100
SELECT count() FROM bitmap_research.dataset WHERE A < 100 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 250
SELECT count() FROM bitmap_research.dataset WHERE A < 250 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 500
SELECT count() FROM bitmap_research.dataset WHERE A < 500 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 750
SELECT count() FROM bitmap_research.dataset WHERE A < 750 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 864
SELECT count() FROM bitmap_research.dataset WHERE A < 864 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 900
SELECT count() FROM bitmap_research.dataset WHERE A < 900 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 998
SELECT count() FROM bitmap_research.dataset WHERE A < 998 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A < 999
SELECT count() FROM bitmap_research.dataset WHERE A < 999 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 0
SELECT count() FROM bitmap_research.dataset WHERE A > 0 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 1
SELECT count() FROM bitmap_research.dataset WHERE A > 1 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 50
SELECT count() FROM bitmap_research.dataset WHERE A > 50 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 100
SELECT count() FROM bitmap_research.dataset WHERE A > 100 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 250
SELECT count() FROM bitmap_research.dataset WHERE A > 250 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 500
SELECT count() FROM bitmap_research.dataset WHERE A > 500 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 750
SELECT count() FROM bitmap_research.dataset WHERE A > 750 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 864
SELECT count() FROM bitmap_research.dataset WHERE A > 864 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 900
SELECT count() FROM bitmap_research.dataset WHERE A > 900 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 998
SELECT count() FROM bitmap_research.dataset WHERE A > 998 SETTINGS use_query_cache=0, max_threads=4;

-- baseline: A > 999
SELECT count() FROM bitmap_research.dataset WHERE A > 999 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 0
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 0 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 1
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 1 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 50
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 50 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 100
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 100 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 250
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 250 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 500
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 500 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 750
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 750 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 864
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 864 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 900
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 900 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 998
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 998 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A = 999
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 999 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 0
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 0 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 1
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 1 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 50
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 50 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 100
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 100 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 250
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 250 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 500
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 500 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 750
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 750 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 864
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 864 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 900
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 900 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 998
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 998 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A != 999
SELECT 1000000 - groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value = 999 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 0
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 0 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 1
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 1 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 50
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 50 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 100
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 100 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 250
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 250 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 500
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 500 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 750
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 750 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 864
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 864 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 900
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 900 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 998
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 998 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A <= 999
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value <= 999 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 0
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 0 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 1
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 1 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 50
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 50 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 100
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 100 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 250
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 250 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 500
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 500 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 750
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 750 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 864
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 864 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 900
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 900 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 998
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 998 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A >= 999
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value >= 999 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 0
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 0 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 1
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 1 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 50
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 50 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 100
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 100 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 250
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 250 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 500
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 500 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 750
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 750 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 864
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 864 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 900
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 900 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 998
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 998 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A < 999
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value < 999 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 0
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 0 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 1
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 1 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 50
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 50 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 100
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 100 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 250
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 250 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 500
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 500 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 750
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 750 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 864
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 864 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 900
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 900 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 998
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 998 SETTINGS use_query_cache=0, max_threads=4;

-- equality: A > 999
SELECT groupBitmapMerge(bm) FROM bitmap_research.eq_single WHERE value > 999 SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 0
SELECT bitmapCardinality(b_1_0) FROM (SELECT anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 1
SELECT bitmapAndnotCardinality(b_1_1,b_1_0) FROM (SELECT anyIf(bm, value = 1) AS b_1_1, anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 1) OR (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 50
SELECT bitmapAndnotCardinality(b_1_50,b_1_49) FROM (SELECT anyIf(bm, value = 50) AS b_1_50, anyIf(bm, value = 49) AS b_1_49 FROM bitmap_research.range_single WHERE (value = 50) OR (value = 49)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 100
SELECT bitmapAndnotCardinality(b_1_100,b_1_99) FROM (SELECT anyIf(bm, value = 100) AS b_1_100, anyIf(bm, value = 99) AS b_1_99 FROM bitmap_research.range_single WHERE (value = 100) OR (value = 99)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 250
SELECT bitmapAndnotCardinality(b_1_250,b_1_249) FROM (SELECT anyIf(bm, value = 250) AS b_1_250, anyIf(bm, value = 249) AS b_1_249 FROM bitmap_research.range_single WHERE (value = 250) OR (value = 249)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 500
SELECT bitmapAndnotCardinality(b_1_500,b_1_499) FROM (SELECT anyIf(bm, value = 500) AS b_1_500, anyIf(bm, value = 499) AS b_1_499 FROM bitmap_research.range_single WHERE (value = 500) OR (value = 499)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 750
SELECT bitmapAndnotCardinality(b_1_750,b_1_749) FROM (SELECT anyIf(bm, value = 750) AS b_1_750, anyIf(bm, value = 749) AS b_1_749 FROM bitmap_research.range_single WHERE (value = 750) OR (value = 749)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 864
SELECT bitmapAndnotCardinality(b_1_864,b_1_863) FROM (SELECT anyIf(bm, value = 864) AS b_1_864, anyIf(bm, value = 863) AS b_1_863 FROM bitmap_research.range_single WHERE (value = 864) OR (value = 863)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 900
SELECT bitmapAndnotCardinality(b_1_900,b_1_899) FROM (SELECT anyIf(bm, value = 900) AS b_1_900, anyIf(bm, value = 899) AS b_1_899 FROM bitmap_research.range_single WHERE (value = 900) OR (value = 899)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 998
SELECT bitmapAndnotCardinality(b_1_998,b_1_997) FROM (SELECT anyIf(bm, value = 998) AS b_1_998, anyIf(bm, value = 997) AS b_1_997 FROM bitmap_research.range_single WHERE (value = 998) OR (value = 997)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A = 999
SELECT 1000000 - (bitmapCardinality(b_1_998)) FROM (SELECT anyIf(bm, value = 998) AS b_1_998 FROM bitmap_research.range_single WHERE (value = 998)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 0
SELECT 1000000 - (bitmapCardinality(b_1_0)) FROM (SELECT anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 1
SELECT 1000000 - (bitmapAndnotCardinality(b_1_1,b_1_0)) FROM (SELECT anyIf(bm, value = 1) AS b_1_1, anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 1) OR (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 50
SELECT 1000000 - (bitmapAndnotCardinality(b_1_50,b_1_49)) FROM (SELECT anyIf(bm, value = 50) AS b_1_50, anyIf(bm, value = 49) AS b_1_49 FROM bitmap_research.range_single WHERE (value = 50) OR (value = 49)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 100
SELECT 1000000 - (bitmapAndnotCardinality(b_1_100,b_1_99)) FROM (SELECT anyIf(bm, value = 100) AS b_1_100, anyIf(bm, value = 99) AS b_1_99 FROM bitmap_research.range_single WHERE (value = 100) OR (value = 99)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 250
SELECT 1000000 - (bitmapAndnotCardinality(b_1_250,b_1_249)) FROM (SELECT anyIf(bm, value = 250) AS b_1_250, anyIf(bm, value = 249) AS b_1_249 FROM bitmap_research.range_single WHERE (value = 250) OR (value = 249)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 500
SELECT 1000000 - (bitmapAndnotCardinality(b_1_500,b_1_499)) FROM (SELECT anyIf(bm, value = 500) AS b_1_500, anyIf(bm, value = 499) AS b_1_499 FROM bitmap_research.range_single WHERE (value = 500) OR (value = 499)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 750
SELECT 1000000 - (bitmapAndnotCardinality(b_1_750,b_1_749)) FROM (SELECT anyIf(bm, value = 750) AS b_1_750, anyIf(bm, value = 749) AS b_1_749 FROM bitmap_research.range_single WHERE (value = 750) OR (value = 749)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 864
SELECT 1000000 - (bitmapAndnotCardinality(b_1_864,b_1_863)) FROM (SELECT anyIf(bm, value = 864) AS b_1_864, anyIf(bm, value = 863) AS b_1_863 FROM bitmap_research.range_single WHERE (value = 864) OR (value = 863)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 900
SELECT 1000000 - (bitmapAndnotCardinality(b_1_900,b_1_899)) FROM (SELECT anyIf(bm, value = 900) AS b_1_900, anyIf(bm, value = 899) AS b_1_899 FROM bitmap_research.range_single WHERE (value = 900) OR (value = 899)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 998
SELECT 1000000 - (bitmapAndnotCardinality(b_1_998,b_1_997)) FROM (SELECT anyIf(bm, value = 998) AS b_1_998, anyIf(bm, value = 997) AS b_1_997 FROM bitmap_research.range_single WHERE (value = 998) OR (value = 997)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A != 999
SELECT 1000000 - (1000000 - (bitmapCardinality(b_1_998))) FROM (SELECT anyIf(bm, value = 998) AS b_1_998 FROM bitmap_research.range_single WHERE (value = 998)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 0
SELECT bitmapCardinality(b_1_0) FROM (SELECT anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 1
SELECT bitmapCardinality(b_1_1) FROM (SELECT anyIf(bm, value = 1) AS b_1_1 FROM bitmap_research.range_single WHERE (value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 50
SELECT bitmapCardinality(b_1_50) FROM (SELECT anyIf(bm, value = 50) AS b_1_50 FROM bitmap_research.range_single WHERE (value = 50)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 100
SELECT bitmapCardinality(b_1_100) FROM (SELECT anyIf(bm, value = 100) AS b_1_100 FROM bitmap_research.range_single WHERE (value = 100)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 250
SELECT bitmapCardinality(b_1_250) FROM (SELECT anyIf(bm, value = 250) AS b_1_250 FROM bitmap_research.range_single WHERE (value = 250)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 500
SELECT bitmapCardinality(b_1_500) FROM (SELECT anyIf(bm, value = 500) AS b_1_500 FROM bitmap_research.range_single WHERE (value = 500)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 750
SELECT bitmapCardinality(b_1_750) FROM (SELECT anyIf(bm, value = 750) AS b_1_750 FROM bitmap_research.range_single WHERE (value = 750)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 864
SELECT bitmapCardinality(b_1_864) FROM (SELECT anyIf(bm, value = 864) AS b_1_864 FROM bitmap_research.range_single WHERE (value = 864)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 900
SELECT bitmapCardinality(b_1_900) FROM (SELECT anyIf(bm, value = 900) AS b_1_900 FROM bitmap_research.range_single WHERE (value = 900)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 998
SELECT bitmapCardinality(b_1_998) FROM (SELECT anyIf(bm, value = 998) AS b_1_998 FROM bitmap_research.range_single WHERE (value = 998)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A <= 999
SELECT 1000000 SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 0
SELECT 1000000 - (0) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 1
SELECT 1000000 - (bitmapCardinality(b_1_0)) FROM (SELECT anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 50
SELECT 1000000 - (bitmapCardinality(b_1_49)) FROM (SELECT anyIf(bm, value = 49) AS b_1_49 FROM bitmap_research.range_single WHERE (value = 49)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 100
SELECT 1000000 - (bitmapCardinality(b_1_99)) FROM (SELECT anyIf(bm, value = 99) AS b_1_99 FROM bitmap_research.range_single WHERE (value = 99)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 250
SELECT 1000000 - (bitmapCardinality(b_1_249)) FROM (SELECT anyIf(bm, value = 249) AS b_1_249 FROM bitmap_research.range_single WHERE (value = 249)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 500
SELECT 1000000 - (bitmapCardinality(b_1_499)) FROM (SELECT anyIf(bm, value = 499) AS b_1_499 FROM bitmap_research.range_single WHERE (value = 499)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 750
SELECT 1000000 - (bitmapCardinality(b_1_749)) FROM (SELECT anyIf(bm, value = 749) AS b_1_749 FROM bitmap_research.range_single WHERE (value = 749)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 864
SELECT 1000000 - (bitmapCardinality(b_1_863)) FROM (SELECT anyIf(bm, value = 863) AS b_1_863 FROM bitmap_research.range_single WHERE (value = 863)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 900
SELECT 1000000 - (bitmapCardinality(b_1_899)) FROM (SELECT anyIf(bm, value = 899) AS b_1_899 FROM bitmap_research.range_single WHERE (value = 899)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 998
SELECT 1000000 - (bitmapCardinality(b_1_997)) FROM (SELECT anyIf(bm, value = 997) AS b_1_997 FROM bitmap_research.range_single WHERE (value = 997)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A >= 999
SELECT 1000000 - (bitmapCardinality(b_1_998)) FROM (SELECT anyIf(bm, value = 998) AS b_1_998 FROM bitmap_research.range_single WHERE (value = 998)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 0
SELECT 0 SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 1
SELECT bitmapCardinality(b_1_0) FROM (SELECT anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 50
SELECT bitmapCardinality(b_1_49) FROM (SELECT anyIf(bm, value = 49) AS b_1_49 FROM bitmap_research.range_single WHERE (value = 49)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 100
SELECT bitmapCardinality(b_1_99) FROM (SELECT anyIf(bm, value = 99) AS b_1_99 FROM bitmap_research.range_single WHERE (value = 99)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 250
SELECT bitmapCardinality(b_1_249) FROM (SELECT anyIf(bm, value = 249) AS b_1_249 FROM bitmap_research.range_single WHERE (value = 249)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 500
SELECT bitmapCardinality(b_1_499) FROM (SELECT anyIf(bm, value = 499) AS b_1_499 FROM bitmap_research.range_single WHERE (value = 499)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 750
SELECT bitmapCardinality(b_1_749) FROM (SELECT anyIf(bm, value = 749) AS b_1_749 FROM bitmap_research.range_single WHERE (value = 749)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 864
SELECT bitmapCardinality(b_1_863) FROM (SELECT anyIf(bm, value = 863) AS b_1_863 FROM bitmap_research.range_single WHERE (value = 863)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 900
SELECT bitmapCardinality(b_1_899) FROM (SELECT anyIf(bm, value = 899) AS b_1_899 FROM bitmap_research.range_single WHERE (value = 899)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 998
SELECT bitmapCardinality(b_1_997) FROM (SELECT anyIf(bm, value = 997) AS b_1_997 FROM bitmap_research.range_single WHERE (value = 997)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A < 999
SELECT bitmapCardinality(b_1_998) FROM (SELECT anyIf(bm, value = 998) AS b_1_998 FROM bitmap_research.range_single WHERE (value = 998)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 0
SELECT 1000000 - (bitmapCardinality(b_1_0)) FROM (SELECT anyIf(bm, value = 0) AS b_1_0 FROM bitmap_research.range_single WHERE (value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 1
SELECT 1000000 - (bitmapCardinality(b_1_1)) FROM (SELECT anyIf(bm, value = 1) AS b_1_1 FROM bitmap_research.range_single WHERE (value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 50
SELECT 1000000 - (bitmapCardinality(b_1_50)) FROM (SELECT anyIf(bm, value = 50) AS b_1_50 FROM bitmap_research.range_single WHERE (value = 50)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 100
SELECT 1000000 - (bitmapCardinality(b_1_100)) FROM (SELECT anyIf(bm, value = 100) AS b_1_100 FROM bitmap_research.range_single WHERE (value = 100)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 250
SELECT 1000000 - (bitmapCardinality(b_1_250)) FROM (SELECT anyIf(bm, value = 250) AS b_1_250 FROM bitmap_research.range_single WHERE (value = 250)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 500
SELECT 1000000 - (bitmapCardinality(b_1_500)) FROM (SELECT anyIf(bm, value = 500) AS b_1_500 FROM bitmap_research.range_single WHERE (value = 500)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 750
SELECT 1000000 - (bitmapCardinality(b_1_750)) FROM (SELECT anyIf(bm, value = 750) AS b_1_750 FROM bitmap_research.range_single WHERE (value = 750)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 864
SELECT 1000000 - (bitmapCardinality(b_1_864)) FROM (SELECT anyIf(bm, value = 864) AS b_1_864 FROM bitmap_research.range_single WHERE (value = 864)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 900
SELECT 1000000 - (bitmapCardinality(b_1_900)) FROM (SELECT anyIf(bm, value = 900) AS b_1_900 FROM bitmap_research.range_single WHERE (value = 900)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 998
SELECT 1000000 - (bitmapCardinality(b_1_998)) FROM (SELECT anyIf(bm, value = 998) AS b_1_998 FROM bitmap_research.range_single WHERE (value = 998)) SETTINGS use_query_cache=0, max_threads=4;

-- range_1: A > 999
SELECT 1000000 - (1000000) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 0
SELECT bitmapCardinality(bitmapAnd(b_1_0,b_2_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 1
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_1,b_2_0),b_1_0) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 1) OR (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 50
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_18,b_2_1),bitmapOr(b_1_17,b_2_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 18) AS b_1_18, anyIf(bm, component = 1 AND value = 17) AS b_1_17, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 18) OR (component = 1 AND value = 17) OR (component = 2 AND value = 1) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 100
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_4,b_2_3),bitmapOr(b_1_3,b_2_2)) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 2) AS b_2_2 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 1 AND value = 3) OR (component = 2 AND value = 3) OR (component = 2 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 250
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_26,b_2_7),bitmapOr(b_1_25,b_2_6)) FROM (SELECT anyIf(bm, component = 1 AND value = 26) AS b_1_26, anyIf(bm, component = 1 AND value = 25) AS b_1_25, anyIf(bm, component = 2 AND value = 7) AS b_2_7, anyIf(bm, component = 2 AND value = 6) AS b_2_6 FROM bitmap_research.range_two WHERE (component = 1 AND value = 26) OR (component = 1 AND value = 25) OR (component = 2 AND value = 7) OR (component = 2 AND value = 6)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 500
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_20,b_2_15),bitmapOr(b_1_19,b_2_14)) FROM (SELECT anyIf(bm, component = 1 AND value = 20) AS b_1_20, anyIf(bm, component = 1 AND value = 19) AS b_1_19, anyIf(bm, component = 2 AND value = 15) AS b_2_15, anyIf(bm, component = 2 AND value = 14) AS b_2_14 FROM bitmap_research.range_two WHERE (component = 1 AND value = 20) OR (component = 1 AND value = 19) OR (component = 2 AND value = 15) OR (component = 2 AND value = 14)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 750
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_14,b_2_23),bitmapOr(b_1_13,b_2_22)) FROM (SELECT anyIf(bm, component = 1 AND value = 14) AS b_1_14, anyIf(bm, component = 1 AND value = 13) AS b_1_13, anyIf(bm, component = 2 AND value = 23) AS b_2_23, anyIf(bm, component = 2 AND value = 22) AS b_2_22 FROM bitmap_research.range_two WHERE (component = 1 AND value = 14) OR (component = 1 AND value = 13) OR (component = 2 AND value = 23) OR (component = 2 AND value = 22)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 864
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_0,b_2_27),b_2_26) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 27) AS b_2_27, anyIf(bm, component = 2 AND value = 26) AS b_2_26 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 27) OR (component = 2 AND value = 26)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 900
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_4,b_2_28),bitmapOr(b_1_3,b_2_27)) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 28) AS b_2_28, anyIf(bm, component = 2 AND value = 27) AS b_2_27 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 1 AND value = 3) OR (component = 2 AND value = 28) OR (component = 2 AND value = 27)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 998
SELECT bitmapAndnotCardinality(b_1_6,bitmapOr(b_1_5,b_2_30)) FROM (SELECT anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 1 AND value = 5) AS b_1_5, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 6) OR (component = 1 AND value = 5) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A = 999
SELECT bitmapAndnotCardinality(b_1_7,bitmapOr(b_1_6,b_2_30)) FROM (SELECT anyIf(bm, component = 1 AND value = 7) AS b_1_7, anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 7) OR (component = 1 AND value = 6) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_1_0,b_2_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 1
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_1,b_2_0),b_1_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 1) OR (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 50
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_18,b_2_1),bitmapOr(b_1_17,b_2_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 18) AS b_1_18, anyIf(bm, component = 1 AND value = 17) AS b_1_17, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 18) OR (component = 1 AND value = 17) OR (component = 2 AND value = 1) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 100
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_4,b_2_3),bitmapOr(b_1_3,b_2_2))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 2) AS b_2_2 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 1 AND value = 3) OR (component = 2 AND value = 3) OR (component = 2 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 250
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_26,b_2_7),bitmapOr(b_1_25,b_2_6))) FROM (SELECT anyIf(bm, component = 1 AND value = 26) AS b_1_26, anyIf(bm, component = 1 AND value = 25) AS b_1_25, anyIf(bm, component = 2 AND value = 7) AS b_2_7, anyIf(bm, component = 2 AND value = 6) AS b_2_6 FROM bitmap_research.range_two WHERE (component = 1 AND value = 26) OR (component = 1 AND value = 25) OR (component = 2 AND value = 7) OR (component = 2 AND value = 6)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 500
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_20,b_2_15),bitmapOr(b_1_19,b_2_14))) FROM (SELECT anyIf(bm, component = 1 AND value = 20) AS b_1_20, anyIf(bm, component = 1 AND value = 19) AS b_1_19, anyIf(bm, component = 2 AND value = 15) AS b_2_15, anyIf(bm, component = 2 AND value = 14) AS b_2_14 FROM bitmap_research.range_two WHERE (component = 1 AND value = 20) OR (component = 1 AND value = 19) OR (component = 2 AND value = 15) OR (component = 2 AND value = 14)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 750
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_14,b_2_23),bitmapOr(b_1_13,b_2_22))) FROM (SELECT anyIf(bm, component = 1 AND value = 14) AS b_1_14, anyIf(bm, component = 1 AND value = 13) AS b_1_13, anyIf(bm, component = 2 AND value = 23) AS b_2_23, anyIf(bm, component = 2 AND value = 22) AS b_2_22 FROM bitmap_research.range_two WHERE (component = 1 AND value = 14) OR (component = 1 AND value = 13) OR (component = 2 AND value = 23) OR (component = 2 AND value = 22)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 864
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_0,b_2_27),b_2_26)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 27) AS b_2_27, anyIf(bm, component = 2 AND value = 26) AS b_2_26 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 27) OR (component = 2 AND value = 26)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 900
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_4,b_2_28),bitmapOr(b_1_3,b_2_27))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 28) AS b_2_28, anyIf(bm, component = 2 AND value = 27) AS b_2_27 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 1 AND value = 3) OR (component = 2 AND value = 28) OR (component = 2 AND value = 27)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 998
SELECT 1000000 - (bitmapAndnotCardinality(b_1_6,bitmapOr(b_1_5,b_2_30))) FROM (SELECT anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 1 AND value = 5) AS b_1_5, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 6) OR (component = 1 AND value = 5) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A != 999
SELECT 1000000 - (bitmapAndnotCardinality(b_1_7,bitmapOr(b_1_6,b_2_30))) FROM (SELECT anyIf(bm, component = 1 AND value = 7) AS b_1_7, anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 7) OR (component = 1 AND value = 6) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 0
SELECT bitmapCardinality(bitmapAnd(b_2_0,b_1_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 1
SELECT bitmapCardinality(bitmapAnd(b_2_0,b_1_1)) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 1) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 50
SELECT bitmapCardinality(bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_18))) FROM (SELECT anyIf(bm, component = 1 AND value = 18) AS b_1_18, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1 FROM bitmap_research.range_two WHERE (component = 1 AND value = 18) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 100
SELECT bitmapCardinality(bitmapOr(b_2_2,bitmapAnd(b_2_3,b_1_4))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 2 AND value = 2) OR (component = 2 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 250
SELECT bitmapCardinality(bitmapOr(b_2_6,bitmapAnd(b_2_7,b_1_26))) FROM (SELECT anyIf(bm, component = 1 AND value = 26) AS b_1_26, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 2 AND value = 7) AS b_2_7 FROM bitmap_research.range_two WHERE (component = 1 AND value = 26) OR (component = 2 AND value = 6) OR (component = 2 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 500
SELECT bitmapCardinality(bitmapOr(b_2_14,bitmapAnd(b_2_15,b_1_20))) FROM (SELECT anyIf(bm, component = 1 AND value = 20) AS b_1_20, anyIf(bm, component = 2 AND value = 14) AS b_2_14, anyIf(bm, component = 2 AND value = 15) AS b_2_15 FROM bitmap_research.range_two WHERE (component = 1 AND value = 20) OR (component = 2 AND value = 14) OR (component = 2 AND value = 15)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 750
SELECT bitmapCardinality(bitmapOr(b_2_22,bitmapAnd(b_2_23,b_1_14))) FROM (SELECT anyIf(bm, component = 1 AND value = 14) AS b_1_14, anyIf(bm, component = 2 AND value = 22) AS b_2_22, anyIf(bm, component = 2 AND value = 23) AS b_2_23 FROM bitmap_research.range_two WHERE (component = 1 AND value = 14) OR (component = 2 AND value = 22) OR (component = 2 AND value = 23)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 864
SELECT bitmapCardinality(bitmapOr(b_2_26,bitmapAnd(b_2_27,b_1_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 26) AS b_2_26, anyIf(bm, component = 2 AND value = 27) AS b_2_27 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 26) OR (component = 2 AND value = 27)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 900
SELECT bitmapCardinality(bitmapOr(b_2_27,bitmapAnd(b_2_28,b_1_4))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 2 AND value = 27) AS b_2_27, anyIf(bm, component = 2 AND value = 28) AS b_2_28 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 2 AND value = 27) OR (component = 2 AND value = 28)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 998
SELECT bitmapCardinality(bitmapOr(b_2_30,b_1_6)) FROM (SELECT anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 6) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A <= 999
SELECT 1000000 SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 0
SELECT 1000000 - (0) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_2_0,b_1_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 50
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_17)))) FROM (SELECT anyIf(bm, component = 1 AND value = 17) AS b_1_17, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1 FROM bitmap_research.range_two WHERE (component = 1 AND value = 17) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 100
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_2,bitmapAnd(b_2_3,b_1_3)))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3 FROM bitmap_research.range_two WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 2) OR (component = 2 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 250
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_6,bitmapAnd(b_2_7,b_1_25)))) FROM (SELECT anyIf(bm, component = 1 AND value = 25) AS b_1_25, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 2 AND value = 7) AS b_2_7 FROM bitmap_research.range_two WHERE (component = 1 AND value = 25) OR (component = 2 AND value = 6) OR (component = 2 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 500
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_14,bitmapAnd(b_2_15,b_1_19)))) FROM (SELECT anyIf(bm, component = 1 AND value = 19) AS b_1_19, anyIf(bm, component = 2 AND value = 14) AS b_2_14, anyIf(bm, component = 2 AND value = 15) AS b_2_15 FROM bitmap_research.range_two WHERE (component = 1 AND value = 19) OR (component = 2 AND value = 14) OR (component = 2 AND value = 15)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_22,bitmapAnd(b_2_23,b_1_13)))) FROM (SELECT anyIf(bm, component = 1 AND value = 13) AS b_1_13, anyIf(bm, component = 2 AND value = 22) AS b_2_22, anyIf(bm, component = 2 AND value = 23) AS b_2_23 FROM bitmap_research.range_two WHERE (component = 1 AND value = 13) OR (component = 2 AND value = 22) OR (component = 2 AND value = 23)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_25,b_2_26))) FROM (SELECT anyIf(bm, component = 2 AND value = 25) AS b_2_25, anyIf(bm, component = 2 AND value = 26) AS b_2_26 FROM bitmap_research.range_two WHERE (component = 2 AND value = 25) OR (component = 2 AND value = 26)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_27,bitmapAnd(b_2_28,b_1_3)))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 27) AS b_2_27, anyIf(bm, component = 2 AND value = 28) AS b_2_28 FROM bitmap_research.range_two WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 27) OR (component = 2 AND value = 28)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_30,b_1_5))) FROM (SELECT anyIf(bm, component = 1 AND value = 5) AS b_1_5, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 5) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A >= 999
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_30,b_1_6))) FROM (SELECT anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 6) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 0
SELECT 0 SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 1
SELECT bitmapCardinality(bitmapAnd(b_2_0,b_1_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 50
SELECT bitmapCardinality(bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_17))) FROM (SELECT anyIf(bm, component = 1 AND value = 17) AS b_1_17, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1 FROM bitmap_research.range_two WHERE (component = 1 AND value = 17) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 100
SELECT bitmapCardinality(bitmapOr(b_2_2,bitmapAnd(b_2_3,b_1_3))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3 FROM bitmap_research.range_two WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 2) OR (component = 2 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 250
SELECT bitmapCardinality(bitmapOr(b_2_6,bitmapAnd(b_2_7,b_1_25))) FROM (SELECT anyIf(bm, component = 1 AND value = 25) AS b_1_25, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 2 AND value = 7) AS b_2_7 FROM bitmap_research.range_two WHERE (component = 1 AND value = 25) OR (component = 2 AND value = 6) OR (component = 2 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 500
SELECT bitmapCardinality(bitmapOr(b_2_14,bitmapAnd(b_2_15,b_1_19))) FROM (SELECT anyIf(bm, component = 1 AND value = 19) AS b_1_19, anyIf(bm, component = 2 AND value = 14) AS b_2_14, anyIf(bm, component = 2 AND value = 15) AS b_2_15 FROM bitmap_research.range_two WHERE (component = 1 AND value = 19) OR (component = 2 AND value = 14) OR (component = 2 AND value = 15)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 750
SELECT bitmapCardinality(bitmapOr(b_2_22,bitmapAnd(b_2_23,b_1_13))) FROM (SELECT anyIf(bm, component = 1 AND value = 13) AS b_1_13, anyIf(bm, component = 2 AND value = 22) AS b_2_22, anyIf(bm, component = 2 AND value = 23) AS b_2_23 FROM bitmap_research.range_two WHERE (component = 1 AND value = 13) OR (component = 2 AND value = 22) OR (component = 2 AND value = 23)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 864
SELECT bitmapCardinality(bitmapOr(b_2_25,b_2_26)) FROM (SELECT anyIf(bm, component = 2 AND value = 25) AS b_2_25, anyIf(bm, component = 2 AND value = 26) AS b_2_26 FROM bitmap_research.range_two WHERE (component = 2 AND value = 25) OR (component = 2 AND value = 26)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 900
SELECT bitmapCardinality(bitmapOr(b_2_27,bitmapAnd(b_2_28,b_1_3))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 27) AS b_2_27, anyIf(bm, component = 2 AND value = 28) AS b_2_28 FROM bitmap_research.range_two WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 27) OR (component = 2 AND value = 28)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 998
SELECT bitmapCardinality(bitmapOr(b_2_30,b_1_5)) FROM (SELECT anyIf(bm, component = 1 AND value = 5) AS b_1_5, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 5) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A < 999
SELECT bitmapCardinality(bitmapOr(b_2_30,b_1_6)) FROM (SELECT anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 6) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_2_0,b_1_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_2_0,b_1_1))) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0 FROM bitmap_research.range_two WHERE (component = 1 AND value = 1) OR (component = 2 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 50
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_18)))) FROM (SELECT anyIf(bm, component = 1 AND value = 18) AS b_1_18, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1 FROM bitmap_research.range_two WHERE (component = 1 AND value = 18) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 100
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_2,bitmapAnd(b_2_3,b_1_4)))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 2 AND value = 2) OR (component = 2 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 250
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_6,bitmapAnd(b_2_7,b_1_26)))) FROM (SELECT anyIf(bm, component = 1 AND value = 26) AS b_1_26, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 2 AND value = 7) AS b_2_7 FROM bitmap_research.range_two WHERE (component = 1 AND value = 26) OR (component = 2 AND value = 6) OR (component = 2 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 500
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_14,bitmapAnd(b_2_15,b_1_20)))) FROM (SELECT anyIf(bm, component = 1 AND value = 20) AS b_1_20, anyIf(bm, component = 2 AND value = 14) AS b_2_14, anyIf(bm, component = 2 AND value = 15) AS b_2_15 FROM bitmap_research.range_two WHERE (component = 1 AND value = 20) OR (component = 2 AND value = 14) OR (component = 2 AND value = 15)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_22,bitmapAnd(b_2_23,b_1_14)))) FROM (SELECT anyIf(bm, component = 1 AND value = 14) AS b_1_14, anyIf(bm, component = 2 AND value = 22) AS b_2_22, anyIf(bm, component = 2 AND value = 23) AS b_2_23 FROM bitmap_research.range_two WHERE (component = 1 AND value = 14) OR (component = 2 AND value = 22) OR (component = 2 AND value = 23)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_26,bitmapAnd(b_2_27,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 26) AS b_2_26, anyIf(bm, component = 2 AND value = 27) AS b_2_27 FROM bitmap_research.range_two WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 26) OR (component = 2 AND value = 27)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_27,bitmapAnd(b_2_28,b_1_4)))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 2 AND value = 27) AS b_2_27, anyIf(bm, component = 2 AND value = 28) AS b_2_28 FROM bitmap_research.range_two WHERE (component = 1 AND value = 4) OR (component = 2 AND value = 27) OR (component = 2 AND value = 28)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_2_30,b_1_6))) FROM (SELECT anyIf(bm, component = 1 AND value = 6) AS b_1_6, anyIf(bm, component = 2 AND value = 30) AS b_2_30 FROM bitmap_research.range_two WHERE (component = 1 AND value = 6) OR (component = 2 AND value = 30)) SETTINGS use_query_cache=0, max_threads=4;

-- range_2: A > 999
SELECT 1000000 - (1000000) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 0
SELECT bitmapCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 1
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_1,b_2_0),b_3_0),b_1_0) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 1) OR (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 50
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_5),b_3_0),b_2_4) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 5) OR (component = 2 AND value = 4) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 100
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_1),b_3_0) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 1) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 250
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_5),b_3_2),bitmapOr(b_2_4,b_3_1)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 1) AS b_3_1 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 5) OR (component = 2 AND value = 4) OR (component = 3 AND value = 2) OR (component = 3 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 500
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_5),b_3_4) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 5) AS b_3_5, anyIf(bm, component = 3 AND value = 4) AS b_3_4 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 5) OR (component = 3 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 750
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_5),b_3_7),bitmapOr(b_2_4,b_3_6)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 6) AS b_3_6 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 5) OR (component = 2 AND value = 4) OR (component = 3 AND value = 7) OR (component = 3 AND value = 6)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 864
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_4,b_2_6),b_3_8),bitmapOr(bitmapOr(b_1_3,b_2_5),b_3_7)) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 8) AS b_3_8, anyIf(bm, component = 3 AND value = 7) AS b_3_7 FROM bitmap_research.range_three WHERE (component = 1 AND value = 4) OR (component = 1 AND value = 3) OR (component = 2 AND value = 6) OR (component = 2 AND value = 5) OR (component = 3 AND value = 8) OR (component = 3 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 900
SELECT bitmapAndnotCardinality(bitmapAnd(b_1_0,b_2_0),b_3_8) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 998
SELECT bitmapAndnotCardinality(b_1_8,bitmapOr(bitmapOr(b_1_7,b_2_8),b_3_8)) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 1 AND value = 7) AS b_1_7, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 1 AND value = 7) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A = 999
SELECT 1000000 - (bitmapCardinality(bitmapOr(bitmapOr(b_1_8,b_2_8),b_3_8))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 1
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_1,b_2_0),b_3_0),b_1_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 1) OR (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 50
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_5),b_3_0),b_2_4)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 5) OR (component = 2 AND value = 4) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 100
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_1),b_3_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 1) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 250
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_5),b_3_2),bitmapOr(b_2_4,b_3_1))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 1) AS b_3_1 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 5) OR (component = 2 AND value = 4) OR (component = 3 AND value = 2) OR (component = 3 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 500
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_5),b_3_4)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 5) AS b_3_5, anyIf(bm, component = 3 AND value = 4) AS b_3_4 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 5) OR (component = 3 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 750
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_5),b_3_7),bitmapOr(b_2_4,b_3_6))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 6) AS b_3_6 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 5) OR (component = 2 AND value = 4) OR (component = 3 AND value = 7) OR (component = 3 AND value = 6)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 864
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_4,b_2_6),b_3_8),bitmapOr(bitmapOr(b_1_3,b_2_5),b_3_7))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 8) AS b_3_8, anyIf(bm, component = 3 AND value = 7) AS b_3_7 FROM bitmap_research.range_three WHERE (component = 1 AND value = 4) OR (component = 1 AND value = 3) OR (component = 2 AND value = 6) OR (component = 2 AND value = 5) OR (component = 3 AND value = 8) OR (component = 3 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 900
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_1_0,b_2_0),b_3_8)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 998
SELECT 1000000 - (bitmapAndnotCardinality(b_1_8,bitmapOr(bitmapOr(b_1_7,b_2_8),b_3_8))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 1 AND value = 7) AS b_1_7, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 1 AND value = 7) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A != 999
SELECT 1000000 - (1000000 - (bitmapCardinality(bitmapOr(bitmapOr(b_1_8,b_2_8),b_3_8)))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 0
SELECT bitmapCardinality(bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 1
SELECT bitmapCardinality(bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_1))) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 50
SELECT bitmapCardinality(bitmapAnd(b_3_0,bitmapOr(b_2_4,bitmapAnd(b_2_5,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 5) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 100
SELECT bitmapCardinality(bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 250
SELECT bitmapCardinality(bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_4,bitmapAnd(b_2_5,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 5) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 500
SELECT bitmapCardinality(bitmapOr(b_3_4,bitmapAnd(b_3_5,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 3 AND value = 5) AS b_3_5 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 4) OR (component = 3 AND value = 5)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 750
SELECT bitmapCardinality(bitmapOr(b_3_6,bitmapAnd(b_3_7,bitmapOr(b_2_4,bitmapAnd(b_2_5,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 6) AS b_3_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 5) OR (component = 3 AND value = 6) OR (component = 3 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 864
SELECT bitmapCardinality(bitmapOr(b_3_7,bitmapAnd(b_3_8,bitmapOr(b_2_5,bitmapAnd(b_2_6,b_1_4))))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 4) OR (component = 2 AND value = 5) OR (component = 2 AND value = 6) OR (component = 3 AND value = 7) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 900
SELECT bitmapCardinality(bitmapOr(b_3_8,bitmapAnd(b_2_0,b_1_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 998
SELECT bitmapCardinality(bitmapOr(b_3_8,bitmapOr(b_2_8,b_1_8))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A <= 999
SELECT 1000000 SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 0
SELECT 1000000 - (0) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 50
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_3_0,bitmapOr(b_2_3,b_2_4)))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 100
SELECT 1000000 - (bitmapCardinality(b_3_0)) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 250
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_3,b_2_4))))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2 FROM bitmap_research.range_three WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 500
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_3,b_3_4))) FROM (SELECT anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4 FROM bitmap_research.range_three WHERE (component = 3 AND value = 3) OR (component = 3 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_6,bitmapAnd(b_3_7,bitmapOr(b_2_3,b_2_4))))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 6) AS b_3_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7 FROM bitmap_research.range_three WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 6) OR (component = 3 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_7,bitmapAnd(b_3_8,bitmapOr(b_2_5,bitmapAnd(b_2_6,b_1_3)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 5) OR (component = 2 AND value = 6) OR (component = 3 AND value = 7) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_7,b_3_8))) FROM (SELECT anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 3 AND value = 7) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_8,bitmapOr(b_2_8,b_1_7)))) FROM (SELECT anyIf(bm, component = 1 AND value = 7) AS b_1_7, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 7) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A >= 999
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_8,bitmapOr(b_2_8,b_1_8)))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 0
SELECT 0 SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 1
SELECT bitmapCardinality(bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 50
SELECT bitmapCardinality(bitmapAnd(b_3_0,bitmapOr(b_2_3,b_2_4))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 100
SELECT bitmapCardinality(b_3_0) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 250
SELECT bitmapCardinality(bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_3,b_2_4)))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2 FROM bitmap_research.range_three WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 500
SELECT bitmapCardinality(bitmapOr(b_3_3,b_3_4)) FROM (SELECT anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4 FROM bitmap_research.range_three WHERE (component = 3 AND value = 3) OR (component = 3 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 750
SELECT bitmapCardinality(bitmapOr(b_3_6,bitmapAnd(b_3_7,bitmapOr(b_2_3,b_2_4)))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 6) AS b_3_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7 FROM bitmap_research.range_three WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 6) OR (component = 3 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 864
SELECT bitmapCardinality(bitmapOr(b_3_7,bitmapAnd(b_3_8,bitmapOr(b_2_5,bitmapAnd(b_2_6,b_1_3))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 5) OR (component = 2 AND value = 6) OR (component = 3 AND value = 7) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 900
SELECT bitmapCardinality(bitmapOr(b_3_7,b_3_8)) FROM (SELECT anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 3 AND value = 7) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 998
SELECT bitmapCardinality(bitmapOr(b_3_8,bitmapOr(b_2_8,b_1_7))) FROM (SELECT anyIf(bm, component = 1 AND value = 7) AS b_1_7, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 7) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A < 999
SELECT bitmapCardinality(bitmapOr(b_3_8,bitmapOr(b_2_8,b_1_8))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_1)))) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 50
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_3_0,bitmapOr(b_2_4,bitmapAnd(b_2_5,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 0) AS b_3_0 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 5) OR (component = 3 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 100
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapAnd(b_2_0,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 250
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_4,bitmapAnd(b_2_5,b_1_0)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 5) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 500
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_4,bitmapAnd(b_3_5,bitmapAnd(b_2_0,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 3 AND value = 5) AS b_3_5 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 4) OR (component = 3 AND value = 5)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_6,bitmapAnd(b_3_7,bitmapOr(b_2_4,bitmapAnd(b_2_5,b_1_0)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 3 AND value = 6) AS b_3_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 5) OR (component = 3 AND value = 6) OR (component = 3 AND value = 7)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_7,bitmapAnd(b_3_8,bitmapOr(b_2_5,bitmapAnd(b_2_6,b_1_4)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 4) AS b_1_4, anyIf(bm, component = 2 AND value = 5) AS b_2_5, anyIf(bm, component = 2 AND value = 6) AS b_2_6, anyIf(bm, component = 3 AND value = 7) AS b_3_7, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 4) OR (component = 2 AND value = 5) OR (component = 2 AND value = 6) OR (component = 3 AND value = 7) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_8,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_3_8,bitmapOr(b_2_8,b_1_8)))) FROM (SELECT anyIf(bm, component = 1 AND value = 8) AS b_1_8, anyIf(bm, component = 2 AND value = 8) AS b_2_8, anyIf(bm, component = 3 AND value = 8) AS b_3_8 FROM bitmap_research.range_three WHERE (component = 1 AND value = 8) OR (component = 2 AND value = 8) OR (component = 3 AND value = 8)) SETTINGS use_query_cache=0, max_threads=4;

-- range_3: A > 999
SELECT 1000000 - (1000000) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 0
SELECT bitmapCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 1
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_1,b_2_0),b_3_0),b_4_0),b_1_0) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 1) OR (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 50
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_4),b_3_1),b_4_0),bitmapOr(b_2_3,b_3_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 3) OR (component = 3 AND value = 1) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 100
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_2),b_3_3),b_4_0),bitmapOr(b_2_1,b_3_2)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 2) OR (component = 2 AND value = 1) OR (component = 3 AND value = 3) OR (component = 3 AND value = 2) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 250
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_2),b_3_2),b_4_1),bitmapOr(bitmapOr(b_2_1,b_3_1),b_4_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 1) AS b_4_1, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 2) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 1) OR (component = 4 AND value = 1) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 500
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_4),b_3_4),b_4_2),bitmapOr(bitmapOr(b_2_3,b_3_3),b_4_1)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 2) AS b_4_2, anyIf(bm, component = 4 AND value = 1) AS b_4_1 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 3) OR (component = 3 AND value = 4) OR (component = 3 AND value = 3) OR (component = 4 AND value = 2) OR (component = 4 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 750
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_1),b_4_4),bitmapOr(b_3_0,b_4_3)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 4) AS b_4_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 1) OR (component = 3 AND value = 0) OR (component = 4 AND value = 4) OR (component = 4 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 864
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_2_4,b_3_4),b_4_4),bitmapOr(bitmapOr(bitmapOr(b_1_3,b_2_3),b_3_3),b_4_3)) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 4) OR (component = 2 AND value = 3) OR (component = 3 AND value = 4) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4) OR (component = 4 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 900
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_4) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 998
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_3,b_2_1),b_3_3),bitmapOr(bitmapOr(bitmapOr(b_1_2,b_2_0),b_3_2),b_4_4)) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 1 AND value = 2) AS b_1_2, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 1 AND value = 2) OR (component = 2 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 3) OR (component = 3 AND value = 2) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A = 999
SELECT bitmapAndnotCardinality(bitmapAnd(b_2_1,b_3_3),bitmapOr(bitmapOr(bitmapOr(b_1_3,b_2_0),b_3_2),b_4_4)) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 3) OR (component = 3 AND value = 2) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 1
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_1,b_2_0),b_3_0),b_4_0),b_1_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 1) OR (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 50
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_4),b_3_1),b_4_0),bitmapOr(b_2_3,b_3_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 3) OR (component = 3 AND value = 1) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 100
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_2),b_3_3),b_4_0),bitmapOr(b_2_1,b_3_2))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 2) OR (component = 2 AND value = 1) OR (component = 3 AND value = 3) OR (component = 3 AND value = 2) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 250
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_2),b_3_2),b_4_1),bitmapOr(bitmapOr(b_2_1,b_3_1),b_4_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 1) AS b_4_1, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 2) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 1) OR (component = 4 AND value = 1) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 500
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_4),b_3_4),b_4_2),bitmapOr(bitmapOr(b_2_3,b_3_3),b_4_1))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 2) AS b_4_2, anyIf(bm, component = 4 AND value = 1) AS b_4_1 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 4) OR (component = 2 AND value = 3) OR (component = 3 AND value = 4) OR (component = 3 AND value = 3) OR (component = 4 AND value = 2) OR (component = 4 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 750
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_1),b_4_4),bitmapOr(b_3_0,b_4_3))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 4) AS b_4_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 1) OR (component = 3 AND value = 0) OR (component = 4 AND value = 4) OR (component = 4 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 864
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_2_4,b_3_4),b_4_4),bitmapOr(bitmapOr(bitmapOr(b_1_3,b_2_3),b_3_3),b_4_3))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 4) OR (component = 2 AND value = 3) OR (component = 3 AND value = 4) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4) OR (component = 4 AND value = 3)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 900
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_4)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 998
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_3,b_2_1),b_3_3),bitmapOr(bitmapOr(bitmapOr(b_1_2,b_2_0),b_3_2),b_4_4))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 1 AND value = 2) AS b_1_2, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 1 AND value = 2) OR (component = 2 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 3) OR (component = 3 AND value = 2) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A != 999
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_2_1,b_3_3),bitmapOr(bitmapOr(bitmapOr(b_1_3,b_2_0),b_3_2),b_4_4))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 3) OR (component = 3 AND value = 2) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 0
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 1
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_1)))) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 50
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapOr(b_2_3,bitmapAnd(b_2_4,b_1_0)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 100
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_1,bitmapAnd(b_2_2,b_1_0)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 1) OR (component = 2 AND value = 2) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 250
SELECT bitmapCardinality(bitmapOr(b_4_0,bitmapAnd(b_4_1,bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_1,bitmapAnd(b_2_2,b_1_0))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 4 AND value = 1) AS b_4_1 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 1) OR (component = 2 AND value = 2) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2) OR (component = 4 AND value = 0) OR (component = 4 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 500
SELECT bitmapCardinality(bitmapOr(b_4_1,bitmapAnd(b_4_2,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_3,bitmapAnd(b_2_4,b_1_0))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 1) AS b_4_1, anyIf(bm, component = 4 AND value = 2) AS b_4_2 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 1) OR (component = 4 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 750
SELECT bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapAnd(b_2_0,b_1_0)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 864
SELECT bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_3,b_2_4)))))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 900
SELECT bitmapCardinality(bitmapOr(b_4_4,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 998
SELECT bitmapCardinality(bitmapOr(b_4_4,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_3)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A <= 999
SELECT 1000000 SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 0
SELECT 1000000 - (0) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 50
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapOr(b_2_2,b_2_3)))))) FROM (SELECT anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 2 AND value = 2) OR (component = 2 AND value = 3) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 100
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,b_2_1)))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 250
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_0,bitmapAnd(b_4_1,bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_0,b_2_1))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 4 AND value = 1) AS b_4_1 FROM bitmap_research.range_four WHERE (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2) OR (component = 4 AND value = 0) OR (component = 4 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 500
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_1,bitmapAnd(b_4_2,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_2,b_2_3))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 1) AS b_4_1, anyIf(bm, component = 4 AND value = 2) AS b_4_2 FROM bitmap_research.range_four WHERE (component = 2 AND value = 2) OR (component = 2 AND value = 3) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 1) OR (component = 4 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,b_3_0)))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_3,bitmapAnd(b_2_4,b_1_3)))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_3,b_4_4))) FROM (SELECT anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_4,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_2))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 2) AS b_1_2, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 2) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A >= 999
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_4,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_3))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 0
SELECT 0 SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 1
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 50
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapOr(b_2_2,b_2_3))))) FROM (SELECT anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 2 AND value = 2) OR (component = 2 AND value = 3) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 100
SELECT bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,b_2_1))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 250
SELECT bitmapCardinality(bitmapOr(b_4_0,bitmapAnd(b_4_1,bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_0,b_2_1)))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 4 AND value = 1) AS b_4_1 FROM bitmap_research.range_four WHERE (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2) OR (component = 4 AND value = 0) OR (component = 4 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 500
SELECT bitmapCardinality(bitmapOr(b_4_1,bitmapAnd(b_4_2,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_2,b_2_3)))))) FROM (SELECT anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 1) AS b_4_1, anyIf(bm, component = 4 AND value = 2) AS b_4_2 FROM bitmap_research.range_four WHERE (component = 2 AND value = 2) OR (component = 2 AND value = 3) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 1) OR (component = 4 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 750
SELECT bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,b_3_0))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 864
SELECT bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_3,bitmapAnd(b_2_4,b_1_3))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 900
SELECT bitmapCardinality(bitmapOr(b_4_3,b_4_4)) FROM (SELECT anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 998
SELECT bitmapCardinality(bitmapOr(b_4_4,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_2)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 2) AS b_1_2, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 2) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A < 999
SELECT bitmapCardinality(bitmapOr(b_4_4,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_3)))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_1))))) FROM (SELECT anyIf(bm, component = 1 AND value = 1) AS b_1_1, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 1) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 50
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapOr(b_2_3,bitmapAnd(b_2_4,b_1_0))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 100
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_4_0,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_1,bitmapAnd(b_2_2,b_1_0))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 0) AS b_4_0 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 1) OR (component = 2 AND value = 2) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 250
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_0,bitmapAnd(b_4_1,bitmapOr(b_3_1,bitmapAnd(b_3_2,bitmapOr(b_2_1,bitmapAnd(b_2_2,b_1_0)))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 2 AND value = 2) AS b_2_2, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 4 AND value = 1) AS b_4_1 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 1) OR (component = 2 AND value = 2) OR (component = 3 AND value = 1) OR (component = 3 AND value = 2) OR (component = 4 AND value = 0) OR (component = 4 AND value = 1)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 500
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_1,bitmapAnd(b_4_2,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_3,bitmapAnd(b_2_4,b_1_0)))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 1) AS b_4_1, anyIf(bm, component = 4 AND value = 2) AS b_4_2 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 1) OR (component = 4 AND value = 2)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,bitmapOr(b_3_0,bitmapAnd(b_3_1,bitmapAnd(b_2_0,b_1_0))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 3 AND value = 1) AS b_3_1, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 3 AND value = 1) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_3,bitmapAnd(b_4_4,bitmapOr(b_3_3,bitmapAnd(b_3_4,bitmapOr(b_2_3,b_2_4))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 3) AS b_2_3, anyIf(bm, component = 2 AND value = 4) AS b_2_4, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 3 AND value = 4) AS b_3_4, anyIf(bm, component = 4 AND value = 3) AS b_4_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 2 AND value = 3) OR (component = 2 AND value = 4) OR (component = 3 AND value = 3) OR (component = 3 AND value = 4) OR (component = 4 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_4,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_4_4,bitmapOr(b_3_2,bitmapAnd(b_3_3,bitmapOr(b_2_0,bitmapAnd(b_2_1,b_1_3))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 3) AS b_1_3, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 2 AND value = 1) AS b_2_1, anyIf(bm, component = 3 AND value = 2) AS b_3_2, anyIf(bm, component = 3 AND value = 3) AS b_3_3, anyIf(bm, component = 4 AND value = 4) AS b_4_4 FROM bitmap_research.range_four WHERE (component = 1 AND value = 3) OR (component = 2 AND value = 0) OR (component = 2 AND value = 1) OR (component = 3 AND value = 2) OR (component = 3 AND value = 3) OR (component = 4 AND value = 4)) SETTINGS use_query_cache=0, max_threads=4;

-- range_4: A > 999
SELECT 1000000 - (1000000) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 0
SELECT bitmapCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_0),b_5_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 1
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_2_0,b_3_0),b_4_0),b_5_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0),b_1_0) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 50
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_3_0),b_4_0),b_7_0),b_8_0),b_9_0),b_10_0),bitmapOr(bitmapOr(b_2_0,b_5_0),b_6_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 100
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_4_0),b_5_0),b_8_0),b_9_0),b_10_0),bitmapOr(bitmapOr(b_3_0,b_6_0),b_7_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 250
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_3_0),b_9_0),b_10_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_2_0,b_4_0),b_5_0),b_6_0),b_7_0),b_8_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 500
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_4_0),b_10_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_3_0,b_5_0),b_6_0),b_7_0),b_8_0),b_9_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 750
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_5_0),b_9_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_2_0,b_3_0),b_4_0),b_6_0),b_7_0),b_8_0),b_10_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 864
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_0),b_5_0),b_8_0),bitmapOr(bitmapOr(bitmapOr(b_6_0,b_7_0),b_9_0),b_10_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 900
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_4_0),b_5_0),b_6_0),b_7_0),bitmapOr(bitmapOr(bitmapOr(b_3_0,b_8_0),b_9_0),b_10_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 998
SELECT bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_4_0),b_5_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_2_0,b_3_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A = 999
SELECT bitmapAndnotCardinality(bitmapAnd(b_4_0,b_5_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_1_0,b_2_0),b_3_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_0),b_5_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 1
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_2_0,b_3_0),b_4_0),b_5_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0),b_1_0)) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 50
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_3_0),b_4_0),b_7_0),b_8_0),b_9_0),b_10_0),bitmapOr(bitmapOr(b_2_0,b_5_0),b_6_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 100
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_4_0),b_5_0),b_8_0),b_9_0),b_10_0),bitmapOr(bitmapOr(b_3_0,b_6_0),b_7_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 250
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_3_0),b_9_0),b_10_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_2_0,b_4_0),b_5_0),b_6_0),b_7_0),b_8_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 500
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_4_0),b_10_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_3_0,b_5_0),b_6_0),b_7_0),b_8_0),b_9_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 750
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_5_0),b_9_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_2_0,b_3_0),b_4_0),b_6_0),b_7_0),b_8_0),b_10_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 864
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_3_0),b_4_0),b_5_0),b_8_0),bitmapOr(bitmapOr(bitmapOr(b_6_0,b_7_0),b_9_0),b_10_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 900
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(bitmapAnd(b_1_0,b_2_0),b_4_0),b_5_0),b_6_0),b_7_0),bitmapOr(bitmapOr(bitmapOr(b_3_0,b_8_0),b_9_0),b_10_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 998
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(bitmapAnd(b_1_0,b_4_0),b_5_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_2_0,b_3_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A != 999
SELECT 1000000 - (bitmapAndnotCardinality(bitmapAnd(b_4_0,b_5_0),bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(bitmapOr(b_1_0,b_2_0),b_3_0),b_6_0),b_7_0),b_8_0),b_9_0),b_10_0))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 0
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 1
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,b_2_0))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 50
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapOr(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 100
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 250
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapOr(b_4_0,bitmapAnd(b_3_0,bitmapOr(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 500
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 750
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapOr(b_4_0,bitmapOr(b_3_0,bitmapOr(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 864
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 900
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 998
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapOr(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A <= 999
SELECT 1000000 SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 0
SELECT 1000000 - (0) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 50
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,b_2_0)))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 100
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,b_3_0))))))))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 250
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapOr(b_4_0,bitmapAnd(b_3_0,b_2_0)))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 500
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,b_3_0))))))))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapOr(b_4_0,bitmapOr(b_3_0,b_2_0)))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,b_6_0)))))) FROM (SELECT anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,b_3_0))))))))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,b_2_0)))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A >= 999
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapOr(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 0
SELECT 0 SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 1
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 50
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,b_2_0))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 100
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,b_3_0)))))))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 250
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapOr(b_4_0,bitmapAnd(b_3_0,b_2_0))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 500
SELECT bitmapCardinality(bitmapAnd(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,b_3_0)))))))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 750
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapOr(b_4_0,bitmapOr(b_3_0,b_2_0))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 864
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,b_6_0))))) FROM (SELECT anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 900
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,b_3_0)))))))) FROM (SELECT anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 998
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,b_2_0))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A < 999
SELECT bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapOr(b_2_0,b_1_0)))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 0
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 1
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,b_2_0)))))))))) FROM (SELECT anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 50
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapAnd(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapOr(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 100
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 250
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapOr(b_4_0,bitmapAnd(b_3_0,bitmapOr(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 500
SELECT 1000000 - (bitmapCardinality(bitmapAnd(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapOr(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 750
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapAnd(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapOr(b_4_0,bitmapOr(b_3_0,bitmapOr(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 864
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapAnd(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapAnd(b_3_0,bitmapAnd(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 900
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapAnd(b_7_0,bitmapAnd(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapAnd(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 998
SELECT 1000000 - (bitmapCardinality(bitmapOr(b_10_0,bitmapOr(b_9_0,bitmapOr(b_8_0,bitmapOr(b_7_0,bitmapOr(b_6_0,bitmapAnd(b_5_0,bitmapAnd(b_4_0,bitmapOr(b_3_0,bitmapOr(b_2_0,b_1_0))))))))))) FROM (SELECT anyIf(bm, component = 1 AND value = 0) AS b_1_0, anyIf(bm, component = 2 AND value = 0) AS b_2_0, anyIf(bm, component = 3 AND value = 0) AS b_3_0, anyIf(bm, component = 4 AND value = 0) AS b_4_0, anyIf(bm, component = 5 AND value = 0) AS b_5_0, anyIf(bm, component = 6 AND value = 0) AS b_6_0, anyIf(bm, component = 7 AND value = 0) AS b_7_0, anyIf(bm, component = 8 AND value = 0) AS b_8_0, anyIf(bm, component = 9 AND value = 0) AS b_9_0, anyIf(bm, component = 10 AND value = 0) AS b_10_0 FROM bitmap_research.range_binary WHERE (component = 1 AND value = 0) OR (component = 2 AND value = 0) OR (component = 3 AND value = 0) OR (component = 4 AND value = 0) OR (component = 5 AND value = 0) OR (component = 6 AND value = 0) OR (component = 7 AND value = 0) OR (component = 8 AND value = 0) OR (component = 9 AND value = 0) OR (component = 10 AND value = 0)) SETTINGS use_query_cache=0, max_threads=4;

-- binary: A > 999
SELECT 1000000 - (1000000) SETTINGS use_query_cache=0, max_threads=4;
