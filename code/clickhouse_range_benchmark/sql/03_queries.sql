-- Extracted from results/queries.sql; database identifier replaced for reproduction.
-- Fresh schema required for CREATE statements. No SQL was executed during extraction.

SELECT version() FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_report_local.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_report_local.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_report_local.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_report_local.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_report_local.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_report_local.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_report_local.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_report_local.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_report_local.c1000_5x5x5x8 FORMAT TabSeparatedRaw;
