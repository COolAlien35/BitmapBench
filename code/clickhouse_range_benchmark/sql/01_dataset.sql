-- Extracted from results/queries.sql; database identifier replaced for reproduction.
-- Fresh schema required for CREATE statements. No SQL was executed during extraction.

CREATE DATABASE bitmapbench_report_local;

CREATE TABLE bitmapbench_report_local.raw_100 ENGINE=MergeTree ORDER BY row_id AS SELECT toUInt32(row_number() OVER (ORDER BY cityHash64(number), number) - 1) row_id, toUInt16(number % 100) value FROM numbers(100000);

CREATE TABLE bitmapbench_report_local.raw_1000 ENGINE=MergeTree ORDER BY row_id AS SELECT toUInt32(row_number() OVER (ORDER BY cityHash64(number), number) - 1) row_id, toUInt16(number % 1000) value FROM numbers(100000);
