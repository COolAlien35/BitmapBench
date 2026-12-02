-- Extracted from results/queries.sql; database identifier replaced for reproduction.
-- Fresh schema required for CREATE statements. No SQL was executed during extraction.

EXPLAIN PLAN SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value <= 50 FORMAT TabSeparatedRaw;

EXPLAIN PLAN SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value <= 500 FORMAT TabSeparatedRaw;
