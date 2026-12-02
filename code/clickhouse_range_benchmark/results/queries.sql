SELECT version() FORMAT TabSeparatedRaw;

CREATE DATABASE bitmapbench_4d0e7edb5a73;

CREATE TABLE bitmapbench_4d0e7edb5a73.raw_100 ENGINE=MergeTree ORDER BY row_id AS SELECT toUInt32(row_number() OVER (ORDER BY cityHash64(number), number) - 1) row_id, toUInt16(number % 100) value FROM numbers(100000);

CREATE TABLE bitmapbench_4d0e7edb5a73.c100_100 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b0_3, 'AggregateFunction(groupBitmap, UInt32)') AS b0_3, CAST(b0_4, 'AggregateFunction(groupBitmap, UInt32)') AS b0_4, CAST(b0_5, 'AggregateFunction(groupBitmap, UInt32)') AS b0_5, CAST(b0_6, 'AggregateFunction(groupBitmap, UInt32)') AS b0_6, CAST(b0_7, 'AggregateFunction(groupBitmap, UInt32)') AS b0_7, CAST(b0_8, 'AggregateFunction(groupBitmap, UInt32)') AS b0_8, CAST(b0_9, 'AggregateFunction(groupBitmap, UInt32)') AS b0_9, CAST(b0_10, 'AggregateFunction(groupBitmap, UInt32)') AS b0_10, CAST(b0_11, 'AggregateFunction(groupBitmap, UInt32)') AS b0_11, CAST(b0_12, 'AggregateFunction(groupBitmap, UInt32)') AS b0_12, CAST(b0_13, 'AggregateFunction(groupBitmap, UInt32)') AS b0_13, CAST(b0_14, 'AggregateFunction(groupBitmap, UInt32)') AS b0_14, CAST(b0_15, 'AggregateFunction(groupBitmap, UInt32)') AS b0_15, CAST(b0_16, 'AggregateFunction(groupBitmap, UInt32)') AS b0_16, CAST(b0_17, 'AggregateFunction(groupBitmap, UInt32)') AS b0_17, CAST(b0_18, 'AggregateFunction(groupBitmap, UInt32)') AS b0_18, CAST(b0_19, 'AggregateFunction(groupBitmap, UInt32)') AS b0_19, CAST(b0_20, 'AggregateFunction(groupBitmap, UInt32)') AS b0_20, CAST(b0_21, 'AggregateFunction(groupBitmap, UInt32)') AS b0_21, CAST(b0_22, 'AggregateFunction(groupBitmap, UInt32)') AS b0_22, CAST(b0_23, 'AggregateFunction(groupBitmap, UInt32)') AS b0_23, CAST(b0_24, 'AggregateFunction(groupBitmap, UInt32)') AS b0_24, CAST(b0_25, 'AggregateFunction(groupBitmap, UInt32)') AS b0_25, CAST(b0_26, 'AggregateFunction(groupBitmap, UInt32)') AS b0_26, CAST(b0_27, 'AggregateFunction(groupBitmap, UInt32)') AS b0_27, CAST(b0_28, 'AggregateFunction(groupBitmap, UInt32)') AS b0_28, CAST(b0_29, 'AggregateFunction(groupBitmap, UInt32)') AS b0_29, CAST(b0_30, 'AggregateFunction(groupBitmap, UInt32)') AS b0_30, CAST(b0_31, 'AggregateFunction(groupBitmap, UInt32)') AS b0_31, CAST(b0_32, 'AggregateFunction(groupBitmap, UInt32)') AS b0_32, CAST(b0_33, 'AggregateFunction(groupBitmap, UInt32)') AS b0_33, CAST(b0_34, 'AggregateFunction(groupBitmap, UInt32)') AS b0_34, CAST(b0_35, 'AggregateFunction(groupBitmap, UInt32)') AS b0_35, CAST(b0_36, 'AggregateFunction(groupBitmap, UInt32)') AS b0_36, CAST(b0_37, 'AggregateFunction(groupBitmap, UInt32)') AS b0_37, CAST(b0_38, 'AggregateFunction(groupBitmap, UInt32)') AS b0_38, CAST(b0_39, 'AggregateFunction(groupBitmap, UInt32)') AS b0_39, CAST(b0_40, 'AggregateFunction(groupBitmap, UInt32)') AS b0_40, CAST(b0_41, 'AggregateFunction(groupBitmap, UInt32)') AS b0_41, CAST(b0_42, 'AggregateFunction(groupBitmap, UInt32)') AS b0_42, CAST(b0_43, 'AggregateFunction(groupBitmap, UInt32)') AS b0_43, CAST(b0_44, 'AggregateFunction(groupBitmap, UInt32)') AS b0_44, CAST(b0_45, 'AggregateFunction(groupBitmap, UInt32)') AS b0_45, CAST(b0_46, 'AggregateFunction(groupBitmap, UInt32)') AS b0_46, CAST(b0_47, 'AggregateFunction(groupBitmap, UInt32)') AS b0_47, CAST(b0_48, 'AggregateFunction(groupBitmap, UInt32)') AS b0_48, CAST(b0_49, 'AggregateFunction(groupBitmap, UInt32)') AS b0_49, CAST(b0_50, 'AggregateFunction(groupBitmap, UInt32)') AS b0_50, CAST(b0_51, 'AggregateFunction(groupBitmap, UInt32)') AS b0_51, CAST(b0_52, 'AggregateFunction(groupBitmap, UInt32)') AS b0_52, CAST(b0_53, 'AggregateFunction(groupBitmap, UInt32)') AS b0_53, CAST(b0_54, 'AggregateFunction(groupBitmap, UInt32)') AS b0_54, CAST(b0_55, 'AggregateFunction(groupBitmap, UInt32)') AS b0_55, CAST(b0_56, 'AggregateFunction(groupBitmap, UInt32)') AS b0_56, CAST(b0_57, 'AggregateFunction(groupBitmap, UInt32)') AS b0_57, CAST(b0_58, 'AggregateFunction(groupBitmap, UInt32)') AS b0_58, CAST(b0_59, 'AggregateFunction(groupBitmap, UInt32)') AS b0_59, CAST(b0_60, 'AggregateFunction(groupBitmap, UInt32)') AS b0_60, CAST(b0_61, 'AggregateFunction(groupBitmap, UInt32)') AS b0_61, CAST(b0_62, 'AggregateFunction(groupBitmap, UInt32)') AS b0_62, CAST(b0_63, 'AggregateFunction(groupBitmap, UInt32)') AS b0_63, CAST(b0_64, 'AggregateFunction(groupBitmap, UInt32)') AS b0_64, CAST(b0_65, 'AggregateFunction(groupBitmap, UInt32)') AS b0_65, CAST(b0_66, 'AggregateFunction(groupBitmap, UInt32)') AS b0_66, CAST(b0_67, 'AggregateFunction(groupBitmap, UInt32)') AS b0_67, CAST(b0_68, 'AggregateFunction(groupBitmap, UInt32)') AS b0_68, CAST(b0_69, 'AggregateFunction(groupBitmap, UInt32)') AS b0_69, CAST(b0_70, 'AggregateFunction(groupBitmap, UInt32)') AS b0_70, CAST(b0_71, 'AggregateFunction(groupBitmap, UInt32)') AS b0_71, CAST(b0_72, 'AggregateFunction(groupBitmap, UInt32)') AS b0_72, CAST(b0_73, 'AggregateFunction(groupBitmap, UInt32)') AS b0_73, CAST(b0_74, 'AggregateFunction(groupBitmap, UInt32)') AS b0_74, CAST(b0_75, 'AggregateFunction(groupBitmap, UInt32)') AS b0_75, CAST(b0_76, 'AggregateFunction(groupBitmap, UInt32)') AS b0_76, CAST(b0_77, 'AggregateFunction(groupBitmap, UInt32)') AS b0_77, CAST(b0_78, 'AggregateFunction(groupBitmap, UInt32)') AS b0_78, CAST(b0_79, 'AggregateFunction(groupBitmap, UInt32)') AS b0_79, CAST(b0_80, 'AggregateFunction(groupBitmap, UInt32)') AS b0_80, CAST(b0_81, 'AggregateFunction(groupBitmap, UInt32)') AS b0_81, CAST(b0_82, 'AggregateFunction(groupBitmap, UInt32)') AS b0_82, CAST(b0_83, 'AggregateFunction(groupBitmap, UInt32)') AS b0_83, CAST(b0_84, 'AggregateFunction(groupBitmap, UInt32)') AS b0_84, CAST(b0_85, 'AggregateFunction(groupBitmap, UInt32)') AS b0_85, CAST(b0_86, 'AggregateFunction(groupBitmap, UInt32)') AS b0_86, CAST(b0_87, 'AggregateFunction(groupBitmap, UInt32)') AS b0_87, CAST(b0_88, 'AggregateFunction(groupBitmap, UInt32)') AS b0_88, CAST(b0_89, 'AggregateFunction(groupBitmap, UInt32)') AS b0_89, CAST(b0_90, 'AggregateFunction(groupBitmap, UInt32)') AS b0_90, CAST(b0_91, 'AggregateFunction(groupBitmap, UInt32)') AS b0_91, CAST(b0_92, 'AggregateFunction(groupBitmap, UInt32)') AS b0_92, CAST(b0_93, 'AggregateFunction(groupBitmap, UInt32)') AS b0_93, CAST(b0_94, 'AggregateFunction(groupBitmap, UInt32)') AS b0_94, CAST(b0_95, 'AggregateFunction(groupBitmap, UInt32)') AS b0_95, CAST(b0_96, 'AggregateFunction(groupBitmap, UInt32)') AS b0_96, CAST(b0_97, 'AggregateFunction(groupBitmap, UInt32)') AS b0_97, CAST(b0_98, 'AggregateFunction(groupBitmap, UInt32)') AS b0_98 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 3) AS b0_3, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 4) AS b0_4, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 5) AS b0_5, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 6) AS b0_6, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 7) AS b0_7, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 8) AS b0_8, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 9) AS b0_9, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 10) AS b0_10, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 11) AS b0_11, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 12) AS b0_12, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 13) AS b0_13, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 14) AS b0_14, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 15) AS b0_15, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 16) AS b0_16, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 17) AS b0_17, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 18) AS b0_18, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 19) AS b0_19, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 20) AS b0_20, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 21) AS b0_21, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 22) AS b0_22, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 23) AS b0_23, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 24) AS b0_24, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 25) AS b0_25, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 26) AS b0_26, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 27) AS b0_27, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 28) AS b0_28, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 29) AS b0_29, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 30) AS b0_30, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 31) AS b0_31, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 32) AS b0_32, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 33) AS b0_33, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 34) AS b0_34, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 35) AS b0_35, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 36) AS b0_36, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 37) AS b0_37, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 38) AS b0_38, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 39) AS b0_39, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 40) AS b0_40, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 41) AS b0_41, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 42) AS b0_42, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 43) AS b0_43, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 44) AS b0_44, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 45) AS b0_45, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 46) AS b0_46, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 47) AS b0_47, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 48) AS b0_48, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 49) AS b0_49, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 50) AS b0_50, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 51) AS b0_51, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 52) AS b0_52, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 53) AS b0_53, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 54) AS b0_54, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 55) AS b0_55, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 56) AS b0_56, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 57) AS b0_57, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 58) AS b0_58, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 59) AS b0_59, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 60) AS b0_60, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 61) AS b0_61, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 62) AS b0_62, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 63) AS b0_63, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 64) AS b0_64, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 65) AS b0_65, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 66) AS b0_66, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 67) AS b0_67, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 68) AS b0_68, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 69) AS b0_69, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 70) AS b0_70, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 71) AS b0_71, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 72) AS b0_72, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 73) AS b0_73, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 74) AS b0_74, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 75) AS b0_75, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 76) AS b0_76, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 77) AS b0_77, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 78) AS b0_78, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 79) AS b0_79, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 80) AS b0_80, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 81) AS b0_81, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 82) AS b0_82, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 83) AS b0_83, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 84) AS b0_84, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 85) AS b0_85, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 86) AS b0_86, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 87) AS b0_87, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 88) AS b0_88, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 89) AS b0_89, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 90) AS b0_90, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 91) AS b0_91, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 92) AS b0_92, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 93) AS b0_93, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 94) AS b0_94, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 95) AS b0_95, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 96) AS b0_96, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 97) AS b0_97, groupBitmapIfState(row_id, (intDiv(value, 1) % 100) <= 98) AS b0_98 FROM bitmapbench_4d0e7edb5a73.raw_100);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b0_3))/2, length(hex(b0_4))/2, length(hex(b0_5))/2, length(hex(b0_6))/2, length(hex(b0_7))/2, length(hex(b0_8))/2, length(hex(b0_9))/2, length(hex(b0_10))/2, length(hex(b0_11))/2, length(hex(b0_12))/2, length(hex(b0_13))/2, length(hex(b0_14))/2, length(hex(b0_15))/2, length(hex(b0_16))/2, length(hex(b0_17))/2, length(hex(b0_18))/2, length(hex(b0_19))/2, length(hex(b0_20))/2, length(hex(b0_21))/2, length(hex(b0_22))/2, length(hex(b0_23))/2, length(hex(b0_24))/2, length(hex(b0_25))/2, length(hex(b0_26))/2, length(hex(b0_27))/2, length(hex(b0_28))/2, length(hex(b0_29))/2, length(hex(b0_30))/2, length(hex(b0_31))/2, length(hex(b0_32))/2, length(hex(b0_33))/2, length(hex(b0_34))/2, length(hex(b0_35))/2, length(hex(b0_36))/2, length(hex(b0_37))/2, length(hex(b0_38))/2, length(hex(b0_39))/2, length(hex(b0_40))/2, length(hex(b0_41))/2, length(hex(b0_42))/2, length(hex(b0_43))/2, length(hex(b0_44))/2, length(hex(b0_45))/2, length(hex(b0_46))/2, length(hex(b0_47))/2, length(hex(b0_48))/2, length(hex(b0_49))/2, length(hex(b0_50))/2, length(hex(b0_51))/2, length(hex(b0_52))/2, length(hex(b0_53))/2, length(hex(b0_54))/2, length(hex(b0_55))/2, length(hex(b0_56))/2, length(hex(b0_57))/2, length(hex(b0_58))/2, length(hex(b0_59))/2, length(hex(b0_60))/2, length(hex(b0_61))/2, length(hex(b0_62))/2, length(hex(b0_63))/2, length(hex(b0_64))/2, length(hex(b0_65))/2, length(hex(b0_66))/2, length(hex(b0_67))/2, length(hex(b0_68))/2, length(hex(b0_69))/2, length(hex(b0_70))/2, length(hex(b0_71))/2, length(hex(b0_72))/2, length(hex(b0_73))/2, length(hex(b0_74))/2, length(hex(b0_75))/2, length(hex(b0_76))/2, length(hex(b0_77))/2, length(hex(b0_78))/2, length(hex(b0_79))/2, length(hex(b0_80))/2, length(hex(b0_81))/2, length(hex(b0_82))/2, length(hex(b0_83))/2, length(hex(b0_84))/2, length(hex(b0_85))/2, length(hex(b0_86))/2, length(hex(b0_87))/2, length(hex(b0_88))/2, length(hex(b0_89))/2, length(hex(b0_90))/2, length(hex(b0_91))/2, length(hex(b0_92))/2, length(hex(b0_93))/2, length(hex(b0_94))/2, length(hex(b0_95))/2, length(hex(b0_96))/2, length(hex(b0_97))/2, length(hex(b0_98))/2]) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c100_100' FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.c100_10x10 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b0_3, 'AggregateFunction(groupBitmap, UInt32)') AS b0_3, CAST(b0_4, 'AggregateFunction(groupBitmap, UInt32)') AS b0_4, CAST(b0_5, 'AggregateFunction(groupBitmap, UInt32)') AS b0_5, CAST(b0_6, 'AggregateFunction(groupBitmap, UInt32)') AS b0_6, CAST(b0_7, 'AggregateFunction(groupBitmap, UInt32)') AS b0_7, CAST(b0_8, 'AggregateFunction(groupBitmap, UInt32)') AS b0_8, CAST(b1_0, 'AggregateFunction(groupBitmap, UInt32)') AS b1_0, CAST(b1_1, 'AggregateFunction(groupBitmap, UInt32)') AS b1_1, CAST(b1_2, 'AggregateFunction(groupBitmap, UInt32)') AS b1_2, CAST(b1_3, 'AggregateFunction(groupBitmap, UInt32)') AS b1_3, CAST(b1_4, 'AggregateFunction(groupBitmap, UInt32)') AS b1_4, CAST(b1_5, 'AggregateFunction(groupBitmap, UInt32)') AS b1_5, CAST(b1_6, 'AggregateFunction(groupBitmap, UInt32)') AS b1_6, CAST(b1_7, 'AggregateFunction(groupBitmap, UInt32)') AS b1_7, CAST(b1_8, 'AggregateFunction(groupBitmap, UInt32)') AS b1_8 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 3) AS b0_3, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 4) AS b0_4, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 5) AS b0_5, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 6) AS b0_6, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 7) AS b0_7, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 8) AS b0_8, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 0) AS b1_0, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 1) AS b1_1, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 2) AS b1_2, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 3) AS b1_3, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 4) AS b1_4, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 5) AS b1_5, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 6) AS b1_6, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 7) AS b1_7, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 8) AS b1_8 FROM bitmapbench_4d0e7edb5a73.raw_100);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b0_3))/2, length(hex(b0_4))/2, length(hex(b0_5))/2, length(hex(b0_6))/2, length(hex(b0_7))/2, length(hex(b0_8))/2, length(hex(b1_0))/2, length(hex(b1_1))/2, length(hex(b1_2))/2, length(hex(b1_3))/2, length(hex(b1_4))/2, length(hex(b1_5))/2, length(hex(b1_6))/2, length(hex(b1_7))/2, length(hex(b1_8))/2]) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c100_10x10' FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.c100_4x5x5 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b1_0, 'AggregateFunction(groupBitmap, UInt32)') AS b1_0, CAST(b1_1, 'AggregateFunction(groupBitmap, UInt32)') AS b1_1, CAST(b1_2, 'AggregateFunction(groupBitmap, UInt32)') AS b1_2, CAST(b1_3, 'AggregateFunction(groupBitmap, UInt32)') AS b1_3, CAST(b2_0, 'AggregateFunction(groupBitmap, UInt32)') AS b2_0, CAST(b2_1, 'AggregateFunction(groupBitmap, UInt32)') AS b2_1, CAST(b2_2, 'AggregateFunction(groupBitmap, UInt32)') AS b2_2, CAST(b2_3, 'AggregateFunction(groupBitmap, UInt32)') AS b2_3 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 4) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 4) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 4) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 0) AS b1_0, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 1) AS b1_1, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 2) AS b1_2, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 3) AS b1_3, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 0) AS b2_0, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 1) AS b2_1, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 2) AS b2_2, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 3) AS b2_3 FROM bitmapbench_4d0e7edb5a73.raw_100);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b1_0))/2, length(hex(b1_1))/2, length(hex(b1_2))/2, length(hex(b1_3))/2, length(hex(b2_0))/2, length(hex(b2_1))/2, length(hex(b2_2))/2, length(hex(b2_3))/2]) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c100_4x5x5' FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.c100_2x2x5x5 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b1_0, 'AggregateFunction(groupBitmap, UInt32)') AS b1_0, CAST(b2_0, 'AggregateFunction(groupBitmap, UInt32)') AS b2_0, CAST(b2_1, 'AggregateFunction(groupBitmap, UInt32)') AS b2_1, CAST(b2_2, 'AggregateFunction(groupBitmap, UInt32)') AS b2_2, CAST(b2_3, 'AggregateFunction(groupBitmap, UInt32)') AS b2_3, CAST(b3_0, 'AggregateFunction(groupBitmap, UInt32)') AS b3_0, CAST(b3_1, 'AggregateFunction(groupBitmap, UInt32)') AS b3_1, CAST(b3_2, 'AggregateFunction(groupBitmap, UInt32)') AS b3_2, CAST(b3_3, 'AggregateFunction(groupBitmap, UInt32)') AS b3_3 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 2) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 2) % 2) <= 0) AS b1_0, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 0) AS b2_0, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 1) AS b2_1, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 2) AS b2_2, groupBitmapIfState(row_id, (intDiv(value, 4) % 5) <= 3) AS b2_3, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 0) AS b3_0, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 1) AS b3_1, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 2) AS b3_2, groupBitmapIfState(row_id, (intDiv(value, 20) % 5) <= 3) AS b3_3 FROM bitmapbench_4d0e7edb5a73.raw_100);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b1_0))/2, length(hex(b2_0))/2, length(hex(b2_1))/2, length(hex(b2_2))/2, length(hex(b2_3))/2, length(hex(b3_0))/2, length(hex(b3_1))/2, length(hex(b3_2))/2, length(hex(b3_3))/2]) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c100_2x2x5x5' FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_33, b0_32)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 98 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 49 AND 83 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 14 AND 60 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, universe))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_85, b0_44)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 98 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, universe)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_98)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_8, b0_8)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_25) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_1, bitmapAnd(b1_2, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_51, b0_41)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_5)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 42 AND 51 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)), bitmapAnd(b1_0, universe))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_24, b0_5)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, universe)), bitmapAnd(b1_0, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)), bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 6 AND 24 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_39, b0_7)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 50 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)), bitmapOr(b1_1, bitmapAnd(b1_2, b0_5)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 25 AND 75 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 8 AND 39 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_6, bitmapAnd(b1_7, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 25 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_20, b0_9)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_75) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 33 AND 33 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_60, b0_13)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b2_0, bitmapOr(b1_0, universe))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 26 AND 32 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapOr(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_0, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_3)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 75 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_1)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_10) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b1_0, universe)), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_83, b0_48)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_32, b0_25)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_97)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 45 AND 85 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 10 AND 20 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_3, bitmapOr(b1_3, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_98) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_1, bitmapAnd(b1_2, b0_4)), bitmapAnd(b1_0, b0_5))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_0, bitmapAnd(b1_1, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_2, bitmapAnd(b1_3, b0_0)))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_50) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 0 AND 10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_8, b0_7))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_5, bitmapAnd(b1_6, b0_0)), bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, universe))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_3, bitmapOr(b2_3, bitmapAnd(b1_0, universe))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_3, bitmapOr(b1_3, b0_2))) FROM bitmapbench_4d0e7edb5a73.c100_4x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c100_10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value BETWEEN 99 AND 99 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_0, universe)))), bitmapAnd(b3_0, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, universe)))))) FROM bitmapbench_4d0e7edb5a73.c100_2x2x5x5 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_75, b0_24)) FROM bitmapbench_4d0e7edb5a73.c100_100 FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.raw_1000 ENGINE=MergeTree ORDER BY row_id AS SELECT toUInt32(row_number() OVER (ORDER BY cityHash64(number), number) - 1) row_id, toUInt16(number % 1000) value FROM numbers(100000);

CREATE TABLE bitmapbench_4d0e7edb5a73.c1000_1000 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b0_3, 'AggregateFunction(groupBitmap, UInt32)') AS b0_3, CAST(b0_4, 'AggregateFunction(groupBitmap, UInt32)') AS b0_4, CAST(b0_5, 'AggregateFunction(groupBitmap, UInt32)') AS b0_5, CAST(b0_6, 'AggregateFunction(groupBitmap, UInt32)') AS b0_6, CAST(b0_7, 'AggregateFunction(groupBitmap, UInt32)') AS b0_7, CAST(b0_8, 'AggregateFunction(groupBitmap, UInt32)') AS b0_8, CAST(b0_9, 'AggregateFunction(groupBitmap, UInt32)') AS b0_9, CAST(b0_10, 'AggregateFunction(groupBitmap, UInt32)') AS b0_10, CAST(b0_11, 'AggregateFunction(groupBitmap, UInt32)') AS b0_11, CAST(b0_12, 'AggregateFunction(groupBitmap, UInt32)') AS b0_12, CAST(b0_13, 'AggregateFunction(groupBitmap, UInt32)') AS b0_13, CAST(b0_14, 'AggregateFunction(groupBitmap, UInt32)') AS b0_14, CAST(b0_15, 'AggregateFunction(groupBitmap, UInt32)') AS b0_15, CAST(b0_16, 'AggregateFunction(groupBitmap, UInt32)') AS b0_16, CAST(b0_17, 'AggregateFunction(groupBitmap, UInt32)') AS b0_17, CAST(b0_18, 'AggregateFunction(groupBitmap, UInt32)') AS b0_18, CAST(b0_19, 'AggregateFunction(groupBitmap, UInt32)') AS b0_19, CAST(b0_20, 'AggregateFunction(groupBitmap, UInt32)') AS b0_20, CAST(b0_21, 'AggregateFunction(groupBitmap, UInt32)') AS b0_21, CAST(b0_22, 'AggregateFunction(groupBitmap, UInt32)') AS b0_22, CAST(b0_23, 'AggregateFunction(groupBitmap, UInt32)') AS b0_23, CAST(b0_24, 'AggregateFunction(groupBitmap, UInt32)') AS b0_24, CAST(b0_25, 'AggregateFunction(groupBitmap, UInt32)') AS b0_25, CAST(b0_26, 'AggregateFunction(groupBitmap, UInt32)') AS b0_26, CAST(b0_27, 'AggregateFunction(groupBitmap, UInt32)') AS b0_27, CAST(b0_28, 'AggregateFunction(groupBitmap, UInt32)') AS b0_28, CAST(b0_29, 'AggregateFunction(groupBitmap, UInt32)') AS b0_29, CAST(b0_30, 'AggregateFunction(groupBitmap, UInt32)') AS b0_30, CAST(b0_31, 'AggregateFunction(groupBitmap, UInt32)') AS b0_31, CAST(b0_32, 'AggregateFunction(groupBitmap, UInt32)') AS b0_32, CAST(b0_33, 'AggregateFunction(groupBitmap, UInt32)') AS b0_33, CAST(b0_34, 'AggregateFunction(groupBitmap, UInt32)') AS b0_34, CAST(b0_35, 'AggregateFunction(groupBitmap, UInt32)') AS b0_35, CAST(b0_36, 'AggregateFunction(groupBitmap, UInt32)') AS b0_36, CAST(b0_37, 'AggregateFunction(groupBitmap, UInt32)') AS b0_37, CAST(b0_38, 'AggregateFunction(groupBitmap, UInt32)') AS b0_38, CAST(b0_39, 'AggregateFunction(groupBitmap, UInt32)') AS b0_39, CAST(b0_40, 'AggregateFunction(groupBitmap, UInt32)') AS b0_40, CAST(b0_41, 'AggregateFunction(groupBitmap, UInt32)') AS b0_41, CAST(b0_42, 'AggregateFunction(groupBitmap, UInt32)') AS b0_42, CAST(b0_43, 'AggregateFunction(groupBitmap, UInt32)') AS b0_43, CAST(b0_44, 'AggregateFunction(groupBitmap, UInt32)') AS b0_44, CAST(b0_45, 'AggregateFunction(groupBitmap, UInt32)') AS b0_45, CAST(b0_46, 'AggregateFunction(groupBitmap, UInt32)') AS b0_46, CAST(b0_47, 'AggregateFunction(groupBitmap, UInt32)') AS b0_47, CAST(b0_48, 'AggregateFunction(groupBitmap, UInt32)') AS b0_48, CAST(b0_49, 'AggregateFunction(groupBitmap, UInt32)') AS b0_49, CAST(b0_50, 'AggregateFunction(groupBitmap, UInt32)') AS b0_50, CAST(b0_51, 'AggregateFunction(groupBitmap, UInt32)') AS b0_51, CAST(b0_52, 'AggregateFunction(groupBitmap, UInt32)') AS b0_52, CAST(b0_53, 'AggregateFunction(groupBitmap, UInt32)') AS b0_53, CAST(b0_54, 'AggregateFunction(groupBitmap, UInt32)') AS b0_54, CAST(b0_55, 'AggregateFunction(groupBitmap, UInt32)') AS b0_55, CAST(b0_56, 'AggregateFunction(groupBitmap, UInt32)') AS b0_56, CAST(b0_57, 'AggregateFunction(groupBitmap, UInt32)') AS b0_57, CAST(b0_58, 'AggregateFunction(groupBitmap, UInt32)') AS b0_58, CAST(b0_59, 'AggregateFunction(groupBitmap, UInt32)') AS b0_59, CAST(b0_60, 'AggregateFunction(groupBitmap, UInt32)') AS b0_60, CAST(b0_61, 'AggregateFunction(groupBitmap, UInt32)') AS b0_61, CAST(b0_62, 'AggregateFunction(groupBitmap, UInt32)') AS b0_62, CAST(b0_63, 'AggregateFunction(groupBitmap, UInt32)') AS b0_63, CAST(b0_64, 'AggregateFunction(groupBitmap, UInt32)') AS b0_64, CAST(b0_65, 'AggregateFunction(groupBitmap, UInt32)') AS b0_65, CAST(b0_66, 'AggregateFunction(groupBitmap, UInt32)') AS b0_66, CAST(b0_67, 'AggregateFunction(groupBitmap, UInt32)') AS b0_67, CAST(b0_68, 'AggregateFunction(groupBitmap, UInt32)') AS b0_68, CAST(b0_69, 'AggregateFunction(groupBitmap, UInt32)') AS b0_69, CAST(b0_70, 'AggregateFunction(groupBitmap, UInt32)') AS b0_70, CAST(b0_71, 'AggregateFunction(groupBitmap, UInt32)') AS b0_71, CAST(b0_72, 'AggregateFunction(groupBitmap, UInt32)') AS b0_72, CAST(b0_73, 'AggregateFunction(groupBitmap, UInt32)') AS b0_73, CAST(b0_74, 'AggregateFunction(groupBitmap, UInt32)') AS b0_74, CAST(b0_75, 'AggregateFunction(groupBitmap, UInt32)') AS b0_75, CAST(b0_76, 'AggregateFunction(groupBitmap, UInt32)') AS b0_76, CAST(b0_77, 'AggregateFunction(groupBitmap, UInt32)') AS b0_77, CAST(b0_78, 'AggregateFunction(groupBitmap, UInt32)') AS b0_78, CAST(b0_79, 'AggregateFunction(groupBitmap, UInt32)') AS b0_79, CAST(b0_80, 'AggregateFunction(groupBitmap, UInt32)') AS b0_80, CAST(b0_81, 'AggregateFunction(groupBitmap, UInt32)') AS b0_81, CAST(b0_82, 'AggregateFunction(groupBitmap, UInt32)') AS b0_82, CAST(b0_83, 'AggregateFunction(groupBitmap, UInt32)') AS b0_83, CAST(b0_84, 'AggregateFunction(groupBitmap, UInt32)') AS b0_84, CAST(b0_85, 'AggregateFunction(groupBitmap, UInt32)') AS b0_85, CAST(b0_86, 'AggregateFunction(groupBitmap, UInt32)') AS b0_86, CAST(b0_87, 'AggregateFunction(groupBitmap, UInt32)') AS b0_87, CAST(b0_88, 'AggregateFunction(groupBitmap, UInt32)') AS b0_88, CAST(b0_89, 'AggregateFunction(groupBitmap, UInt32)') AS b0_89, CAST(b0_90, 'AggregateFunction(groupBitmap, UInt32)') AS b0_90, CAST(b0_91, 'AggregateFunction(groupBitmap, UInt32)') AS b0_91, CAST(b0_92, 'AggregateFunction(groupBitmap, UInt32)') AS b0_92, CAST(b0_93, 'AggregateFunction(groupBitmap, UInt32)') AS b0_93, CAST(b0_94, 'AggregateFunction(groupBitmap, UInt32)') AS b0_94, CAST(b0_95, 'AggregateFunction(groupBitmap, UInt32)') AS b0_95, CAST(b0_96, 'AggregateFunction(groupBitmap, UInt32)') AS b0_96, CAST(b0_97, 'AggregateFunction(groupBitmap, UInt32)') AS b0_97, CAST(b0_98, 'AggregateFunction(groupBitmap, UInt32)') AS b0_98, CAST(b0_99, 'AggregateFunction(groupBitmap, UInt32)') AS b0_99, CAST(b0_100, 'AggregateFunction(groupBitmap, UInt32)') AS b0_100, CAST(b0_101, 'AggregateFunction(groupBitmap, UInt32)') AS b0_101, CAST(b0_102, 'AggregateFunction(groupBitmap, UInt32)') AS b0_102, CAST(b0_103, 'AggregateFunction(groupBitmap, UInt32)') AS b0_103, CAST(b0_104, 'AggregateFunction(groupBitmap, UInt32)') AS b0_104, CAST(b0_105, 'AggregateFunction(groupBitmap, UInt32)') AS b0_105, CAST(b0_106, 'AggregateFunction(groupBitmap, UInt32)') AS b0_106, CAST(b0_107, 'AggregateFunction(groupBitmap, UInt32)') AS b0_107, CAST(b0_108, 'AggregateFunction(groupBitmap, UInt32)') AS b0_108, CAST(b0_109, 'AggregateFunction(groupBitmap, UInt32)') AS b0_109, CAST(b0_110, 'AggregateFunction(groupBitmap, UInt32)') AS b0_110, CAST(b0_111, 'AggregateFunction(groupBitmap, UInt32)') AS b0_111, CAST(b0_112, 'AggregateFunction(groupBitmap, UInt32)') AS b0_112, CAST(b0_113, 'AggregateFunction(groupBitmap, UInt32)') AS b0_113, CAST(b0_114, 'AggregateFunction(groupBitmap, UInt32)') AS b0_114, CAST(b0_115, 'AggregateFunction(groupBitmap, UInt32)') AS b0_115, CAST(b0_116, 'AggregateFunction(groupBitmap, UInt32)') AS b0_116, CAST(b0_117, 'AggregateFunction(groupBitmap, UInt32)') AS b0_117, CAST(b0_118, 'AggregateFunction(groupBitmap, UInt32)') AS b0_118, CAST(b0_119, 'AggregateFunction(groupBitmap, UInt32)') AS b0_119, CAST(b0_120, 'AggregateFunction(groupBitmap, UInt32)') AS b0_120, CAST(b0_121, 'AggregateFunction(groupBitmap, UInt32)') AS b0_121, CAST(b0_122, 'AggregateFunction(groupBitmap, UInt32)') AS b0_122, CAST(b0_123, 'AggregateFunction(groupBitmap, UInt32)') AS b0_123, CAST(b0_124, 'AggregateFunction(groupBitmap, UInt32)') AS b0_124, CAST(b0_125, 'AggregateFunction(groupBitmap, UInt32)') AS b0_125, CAST(b0_126, 'AggregateFunction(groupBitmap, UInt32)') AS b0_126, CAST(b0_127, 'AggregateFunction(groupBitmap, UInt32)') AS b0_127, CAST(b0_128, 'AggregateFunction(groupBitmap, UInt32)') AS b0_128, CAST(b0_129, 'AggregateFunction(groupBitmap, UInt32)') AS b0_129, CAST(b0_130, 'AggregateFunction(groupBitmap, UInt32)') AS b0_130, CAST(b0_131, 'AggregateFunction(groupBitmap, UInt32)') AS b0_131, CAST(b0_132, 'AggregateFunction(groupBitmap, UInt32)') AS b0_132, CAST(b0_133, 'AggregateFunction(groupBitmap, UInt32)') AS b0_133, CAST(b0_134, 'AggregateFunction(groupBitmap, UInt32)') AS b0_134, CAST(b0_135, 'AggregateFunction(groupBitmap, UInt32)') AS b0_135, CAST(b0_136, 'AggregateFunction(groupBitmap, UInt32)') AS b0_136, CAST(b0_137, 'AggregateFunction(groupBitmap, UInt32)') AS b0_137, CAST(b0_138, 'AggregateFunction(groupBitmap, UInt32)') AS b0_138, CAST(b0_139, 'AggregateFunction(groupBitmap, UInt32)') AS b0_139, CAST(b0_140, 'AggregateFunction(groupBitmap, UInt32)') AS b0_140, CAST(b0_141, 'AggregateFunction(groupBitmap, UInt32)') AS b0_141, CAST(b0_142, 'AggregateFunction(groupBitmap, UInt32)') AS b0_142, CAST(b0_143, 'AggregateFunction(groupBitmap, UInt32)') AS b0_143, CAST(b0_144, 'AggregateFunction(groupBitmap, UInt32)') AS b0_144, CAST(b0_145, 'AggregateFunction(groupBitmap, UInt32)') AS b0_145, CAST(b0_146, 'AggregateFunction(groupBitmap, UInt32)') AS b0_146, CAST(b0_147, 'AggregateFunction(groupBitmap, UInt32)') AS b0_147, CAST(b0_148, 'AggregateFunction(groupBitmap, UInt32)') AS b0_148, CAST(b0_149, 'AggregateFunction(groupBitmap, UInt32)') AS b0_149, CAST(b0_150, 'AggregateFunction(groupBitmap, UInt32)') AS b0_150, CAST(b0_151, 'AggregateFunction(groupBitmap, UInt32)') AS b0_151, CAST(b0_152, 'AggregateFunction(groupBitmap, UInt32)') AS b0_152, CAST(b0_153, 'AggregateFunction(groupBitmap, UInt32)') AS b0_153, CAST(b0_154, 'AggregateFunction(groupBitmap, UInt32)') AS b0_154, CAST(b0_155, 'AggregateFunction(groupBitmap, UInt32)') AS b0_155, CAST(b0_156, 'AggregateFunction(groupBitmap, UInt32)') AS b0_156, CAST(b0_157, 'AggregateFunction(groupBitmap, UInt32)') AS b0_157, CAST(b0_158, 'AggregateFunction(groupBitmap, UInt32)') AS b0_158, CAST(b0_159, 'AggregateFunction(groupBitmap, UInt32)') AS b0_159, CAST(b0_160, 'AggregateFunction(groupBitmap, UInt32)') AS b0_160, CAST(b0_161, 'AggregateFunction(groupBitmap, UInt32)') AS b0_161, CAST(b0_162, 'AggregateFunction(groupBitmap, UInt32)') AS b0_162, CAST(b0_163, 'AggregateFunction(groupBitmap, UInt32)') AS b0_163, CAST(b0_164, 'AggregateFunction(groupBitmap, UInt32)') AS b0_164, CAST(b0_165, 'AggregateFunction(groupBitmap, UInt32)') AS b0_165, CAST(b0_166, 'AggregateFunction(groupBitmap, UInt32)') AS b0_166, CAST(b0_167, 'AggregateFunction(groupBitmap, UInt32)') AS b0_167, CAST(b0_168, 'AggregateFunction(groupBitmap, UInt32)') AS b0_168, CAST(b0_169, 'AggregateFunction(groupBitmap, UInt32)') AS b0_169, CAST(b0_170, 'AggregateFunction(groupBitmap, UInt32)') AS b0_170, CAST(b0_171, 'AggregateFunction(groupBitmap, UInt32)') AS b0_171, CAST(b0_172, 'AggregateFunction(groupBitmap, UInt32)') AS b0_172, CAST(b0_173, 'AggregateFunction(groupBitmap, UInt32)') AS b0_173, CAST(b0_174, 'AggregateFunction(groupBitmap, UInt32)') AS b0_174, CAST(b0_175, 'AggregateFunction(groupBitmap, UInt32)') AS b0_175, CAST(b0_176, 'AggregateFunction(groupBitmap, UInt32)') AS b0_176, CAST(b0_177, 'AggregateFunction(groupBitmap, UInt32)') AS b0_177, CAST(b0_178, 'AggregateFunction(groupBitmap, UInt32)') AS b0_178, CAST(b0_179, 'AggregateFunction(groupBitmap, UInt32)') AS b0_179, CAST(b0_180, 'AggregateFunction(groupBitmap, UInt32)') AS b0_180, CAST(b0_181, 'AggregateFunction(groupBitmap, UInt32)') AS b0_181, CAST(b0_182, 'AggregateFunction(groupBitmap, UInt32)') AS b0_182, CAST(b0_183, 'AggregateFunction(groupBitmap, UInt32)') AS b0_183, CAST(b0_184, 'AggregateFunction(groupBitmap, UInt32)') AS b0_184, CAST(b0_185, 'AggregateFunction(groupBitmap, UInt32)') AS b0_185, CAST(b0_186, 'AggregateFunction(groupBitmap, UInt32)') AS b0_186, CAST(b0_187, 'AggregateFunction(groupBitmap, UInt32)') AS b0_187, CAST(b0_188, 'AggregateFunction(groupBitmap, UInt32)') AS b0_188, CAST(b0_189, 'AggregateFunction(groupBitmap, UInt32)') AS b0_189, CAST(b0_190, 'AggregateFunction(groupBitmap, UInt32)') AS b0_190, CAST(b0_191, 'AggregateFunction(groupBitmap, UInt32)') AS b0_191, CAST(b0_192, 'AggregateFunction(groupBitmap, UInt32)') AS b0_192, CAST(b0_193, 'AggregateFunction(groupBitmap, UInt32)') AS b0_193, CAST(b0_194, 'AggregateFunction(groupBitmap, UInt32)') AS b0_194, CAST(b0_195, 'AggregateFunction(groupBitmap, UInt32)') AS b0_195, CAST(b0_196, 'AggregateFunction(groupBitmap, UInt32)') AS b0_196, CAST(b0_197, 'AggregateFunction(groupBitmap, UInt32)') AS b0_197, CAST(b0_198, 'AggregateFunction(groupBitmap, UInt32)') AS b0_198, CAST(b0_199, 'AggregateFunction(groupBitmap, UInt32)') AS b0_199, CAST(b0_200, 'AggregateFunction(groupBitmap, UInt32)') AS b0_200, CAST(b0_201, 'AggregateFunction(groupBitmap, UInt32)') AS b0_201, CAST(b0_202, 'AggregateFunction(groupBitmap, UInt32)') AS b0_202, CAST(b0_203, 'AggregateFunction(groupBitmap, UInt32)') AS b0_203, CAST(b0_204, 'AggregateFunction(groupBitmap, UInt32)') AS b0_204, CAST(b0_205, 'AggregateFunction(groupBitmap, UInt32)') AS b0_205, CAST(b0_206, 'AggregateFunction(groupBitmap, UInt32)') AS b0_206, CAST(b0_207, 'AggregateFunction(groupBitmap, UInt32)') AS b0_207, CAST(b0_208, 'AggregateFunction(groupBitmap, UInt32)') AS b0_208, CAST(b0_209, 'AggregateFunction(groupBitmap, UInt32)') AS b0_209, CAST(b0_210, 'AggregateFunction(groupBitmap, UInt32)') AS b0_210, CAST(b0_211, 'AggregateFunction(groupBitmap, UInt32)') AS b0_211, CAST(b0_212, 'AggregateFunction(groupBitmap, UInt32)') AS b0_212, CAST(b0_213, 'AggregateFunction(groupBitmap, UInt32)') AS b0_213, CAST(b0_214, 'AggregateFunction(groupBitmap, UInt32)') AS b0_214, CAST(b0_215, 'AggregateFunction(groupBitmap, UInt32)') AS b0_215, CAST(b0_216, 'AggregateFunction(groupBitmap, UInt32)') AS b0_216, CAST(b0_217, 'AggregateFunction(groupBitmap, UInt32)') AS b0_217, CAST(b0_218, 'AggregateFunction(groupBitmap, UInt32)') AS b0_218, CAST(b0_219, 'AggregateFunction(groupBitmap, UInt32)') AS b0_219, CAST(b0_220, 'AggregateFunction(groupBitmap, UInt32)') AS b0_220, CAST(b0_221, 'AggregateFunction(groupBitmap, UInt32)') AS b0_221, CAST(b0_222, 'AggregateFunction(groupBitmap, UInt32)') AS b0_222, CAST(b0_223, 'AggregateFunction(groupBitmap, UInt32)') AS b0_223, CAST(b0_224, 'AggregateFunction(groupBitmap, UInt32)') AS b0_224, CAST(b0_225, 'AggregateFunction(groupBitmap, UInt32)') AS b0_225, CAST(b0_226, 'AggregateFunction(groupBitmap, UInt32)') AS b0_226, CAST(b0_227, 'AggregateFunction(groupBitmap, UInt32)') AS b0_227, CAST(b0_228, 'AggregateFunction(groupBitmap, UInt32)') AS b0_228, CAST(b0_229, 'AggregateFunction(groupBitmap, UInt32)') AS b0_229, CAST(b0_230, 'AggregateFunction(groupBitmap, UInt32)') AS b0_230, CAST(b0_231, 'AggregateFunction(groupBitmap, UInt32)') AS b0_231, CAST(b0_232, 'AggregateFunction(groupBitmap, UInt32)') AS b0_232, CAST(b0_233, 'AggregateFunction(groupBitmap, UInt32)') AS b0_233, CAST(b0_234, 'AggregateFunction(groupBitmap, UInt32)') AS b0_234, CAST(b0_235, 'AggregateFunction(groupBitmap, UInt32)') AS b0_235, CAST(b0_236, 'AggregateFunction(groupBitmap, UInt32)') AS b0_236, CAST(b0_237, 'AggregateFunction(groupBitmap, UInt32)') AS b0_237, CAST(b0_238, 'AggregateFunction(groupBitmap, UInt32)') AS b0_238, CAST(b0_239, 'AggregateFunction(groupBitmap, UInt32)') AS b0_239, CAST(b0_240, 'AggregateFunction(groupBitmap, UInt32)') AS b0_240, CAST(b0_241, 'AggregateFunction(groupBitmap, UInt32)') AS b0_241, CAST(b0_242, 'AggregateFunction(groupBitmap, UInt32)') AS b0_242, CAST(b0_243, 'AggregateFunction(groupBitmap, UInt32)') AS b0_243, CAST(b0_244, 'AggregateFunction(groupBitmap, UInt32)') AS b0_244, CAST(b0_245, 'AggregateFunction(groupBitmap, UInt32)') AS b0_245, CAST(b0_246, 'AggregateFunction(groupBitmap, UInt32)') AS b0_246, CAST(b0_247, 'AggregateFunction(groupBitmap, UInt32)') AS b0_247, CAST(b0_248, 'AggregateFunction(groupBitmap, UInt32)') AS b0_248, CAST(b0_249, 'AggregateFunction(groupBitmap, UInt32)') AS b0_249, CAST(b0_250, 'AggregateFunction(groupBitmap, UInt32)') AS b0_250, CAST(b0_251, 'AggregateFunction(groupBitmap, UInt32)') AS b0_251, CAST(b0_252, 'AggregateFunction(groupBitmap, UInt32)') AS b0_252, CAST(b0_253, 'AggregateFunction(groupBitmap, UInt32)') AS b0_253, CAST(b0_254, 'AggregateFunction(groupBitmap, UInt32)') AS b0_254, CAST(b0_255, 'AggregateFunction(groupBitmap, UInt32)') AS b0_255, CAST(b0_256, 'AggregateFunction(groupBitmap, UInt32)') AS b0_256, CAST(b0_257, 'AggregateFunction(groupBitmap, UInt32)') AS b0_257, CAST(b0_258, 'AggregateFunction(groupBitmap, UInt32)') AS b0_258, CAST(b0_259, 'AggregateFunction(groupBitmap, UInt32)') AS b0_259, CAST(b0_260, 'AggregateFunction(groupBitmap, UInt32)') AS b0_260, CAST(b0_261, 'AggregateFunction(groupBitmap, UInt32)') AS b0_261, CAST(b0_262, 'AggregateFunction(groupBitmap, UInt32)') AS b0_262, CAST(b0_263, 'AggregateFunction(groupBitmap, UInt32)') AS b0_263, CAST(b0_264, 'AggregateFunction(groupBitmap, UInt32)') AS b0_264, CAST(b0_265, 'AggregateFunction(groupBitmap, UInt32)') AS b0_265, CAST(b0_266, 'AggregateFunction(groupBitmap, UInt32)') AS b0_266, CAST(b0_267, 'AggregateFunction(groupBitmap, UInt32)') AS b0_267, CAST(b0_268, 'AggregateFunction(groupBitmap, UInt32)') AS b0_268, CAST(b0_269, 'AggregateFunction(groupBitmap, UInt32)') AS b0_269, CAST(b0_270, 'AggregateFunction(groupBitmap, UInt32)') AS b0_270, CAST(b0_271, 'AggregateFunction(groupBitmap, UInt32)') AS b0_271, CAST(b0_272, 'AggregateFunction(groupBitmap, UInt32)') AS b0_272, CAST(b0_273, 'AggregateFunction(groupBitmap, UInt32)') AS b0_273, CAST(b0_274, 'AggregateFunction(groupBitmap, UInt32)') AS b0_274, CAST(b0_275, 'AggregateFunction(groupBitmap, UInt32)') AS b0_275, CAST(b0_276, 'AggregateFunction(groupBitmap, UInt32)') AS b0_276, CAST(b0_277, 'AggregateFunction(groupBitmap, UInt32)') AS b0_277, CAST(b0_278, 'AggregateFunction(groupBitmap, UInt32)') AS b0_278, CAST(b0_279, 'AggregateFunction(groupBitmap, UInt32)') AS b0_279, CAST(b0_280, 'AggregateFunction(groupBitmap, UInt32)') AS b0_280, CAST(b0_281, 'AggregateFunction(groupBitmap, UInt32)') AS b0_281, CAST(b0_282, 'AggregateFunction(groupBitmap, UInt32)') AS b0_282, CAST(b0_283, 'AggregateFunction(groupBitmap, UInt32)') AS b0_283, CAST(b0_284, 'AggregateFunction(groupBitmap, UInt32)') AS b0_284, CAST(b0_285, 'AggregateFunction(groupBitmap, UInt32)') AS b0_285, CAST(b0_286, 'AggregateFunction(groupBitmap, UInt32)') AS b0_286, CAST(b0_287, 'AggregateFunction(groupBitmap, UInt32)') AS b0_287, CAST(b0_288, 'AggregateFunction(groupBitmap, UInt32)') AS b0_288, CAST(b0_289, 'AggregateFunction(groupBitmap, UInt32)') AS b0_289, CAST(b0_290, 'AggregateFunction(groupBitmap, UInt32)') AS b0_290, CAST(b0_291, 'AggregateFunction(groupBitmap, UInt32)') AS b0_291, CAST(b0_292, 'AggregateFunction(groupBitmap, UInt32)') AS b0_292, CAST(b0_293, 'AggregateFunction(groupBitmap, UInt32)') AS b0_293, CAST(b0_294, 'AggregateFunction(groupBitmap, UInt32)') AS b0_294, CAST(b0_295, 'AggregateFunction(groupBitmap, UInt32)') AS b0_295, CAST(b0_296, 'AggregateFunction(groupBitmap, UInt32)') AS b0_296, CAST(b0_297, 'AggregateFunction(groupBitmap, UInt32)') AS b0_297, CAST(b0_298, 'AggregateFunction(groupBitmap, UInt32)') AS b0_298, CAST(b0_299, 'AggregateFunction(groupBitmap, UInt32)') AS b0_299, CAST(b0_300, 'AggregateFunction(groupBitmap, UInt32)') AS b0_300, CAST(b0_301, 'AggregateFunction(groupBitmap, UInt32)') AS b0_301, CAST(b0_302, 'AggregateFunction(groupBitmap, UInt32)') AS b0_302, CAST(b0_303, 'AggregateFunction(groupBitmap, UInt32)') AS b0_303, CAST(b0_304, 'AggregateFunction(groupBitmap, UInt32)') AS b0_304, CAST(b0_305, 'AggregateFunction(groupBitmap, UInt32)') AS b0_305, CAST(b0_306, 'AggregateFunction(groupBitmap, UInt32)') AS b0_306, CAST(b0_307, 'AggregateFunction(groupBitmap, UInt32)') AS b0_307, CAST(b0_308, 'AggregateFunction(groupBitmap, UInt32)') AS b0_308, CAST(b0_309, 'AggregateFunction(groupBitmap, UInt32)') AS b0_309, CAST(b0_310, 'AggregateFunction(groupBitmap, UInt32)') AS b0_310, CAST(b0_311, 'AggregateFunction(groupBitmap, UInt32)') AS b0_311, CAST(b0_312, 'AggregateFunction(groupBitmap, UInt32)') AS b0_312, CAST(b0_313, 'AggregateFunction(groupBitmap, UInt32)') AS b0_313, CAST(b0_314, 'AggregateFunction(groupBitmap, UInt32)') AS b0_314, CAST(b0_315, 'AggregateFunction(groupBitmap, UInt32)') AS b0_315, CAST(b0_316, 'AggregateFunction(groupBitmap, UInt32)') AS b0_316, CAST(b0_317, 'AggregateFunction(groupBitmap, UInt32)') AS b0_317, CAST(b0_318, 'AggregateFunction(groupBitmap, UInt32)') AS b0_318, CAST(b0_319, 'AggregateFunction(groupBitmap, UInt32)') AS b0_319, CAST(b0_320, 'AggregateFunction(groupBitmap, UInt32)') AS b0_320, CAST(b0_321, 'AggregateFunction(groupBitmap, UInt32)') AS b0_321, CAST(b0_322, 'AggregateFunction(groupBitmap, UInt32)') AS b0_322, CAST(b0_323, 'AggregateFunction(groupBitmap, UInt32)') AS b0_323, CAST(b0_324, 'AggregateFunction(groupBitmap, UInt32)') AS b0_324, CAST(b0_325, 'AggregateFunction(groupBitmap, UInt32)') AS b0_325, CAST(b0_326, 'AggregateFunction(groupBitmap, UInt32)') AS b0_326, CAST(b0_327, 'AggregateFunction(groupBitmap, UInt32)') AS b0_327, CAST(b0_328, 'AggregateFunction(groupBitmap, UInt32)') AS b0_328, CAST(b0_329, 'AggregateFunction(groupBitmap, UInt32)') AS b0_329, CAST(b0_330, 'AggregateFunction(groupBitmap, UInt32)') AS b0_330, CAST(b0_331, 'AggregateFunction(groupBitmap, UInt32)') AS b0_331, CAST(b0_332, 'AggregateFunction(groupBitmap, UInt32)') AS b0_332, CAST(b0_333, 'AggregateFunction(groupBitmap, UInt32)') AS b0_333, CAST(b0_334, 'AggregateFunction(groupBitmap, UInt32)') AS b0_334, CAST(b0_335, 'AggregateFunction(groupBitmap, UInt32)') AS b0_335, CAST(b0_336, 'AggregateFunction(groupBitmap, UInt32)') AS b0_336, CAST(b0_337, 'AggregateFunction(groupBitmap, UInt32)') AS b0_337, CAST(b0_338, 'AggregateFunction(groupBitmap, UInt32)') AS b0_338, CAST(b0_339, 'AggregateFunction(groupBitmap, UInt32)') AS b0_339, CAST(b0_340, 'AggregateFunction(groupBitmap, UInt32)') AS b0_340, CAST(b0_341, 'AggregateFunction(groupBitmap, UInt32)') AS b0_341, CAST(b0_342, 'AggregateFunction(groupBitmap, UInt32)') AS b0_342, CAST(b0_343, 'AggregateFunction(groupBitmap, UInt32)') AS b0_343, CAST(b0_344, 'AggregateFunction(groupBitmap, UInt32)') AS b0_344, CAST(b0_345, 'AggregateFunction(groupBitmap, UInt32)') AS b0_345, CAST(b0_346, 'AggregateFunction(groupBitmap, UInt32)') AS b0_346, CAST(b0_347, 'AggregateFunction(groupBitmap, UInt32)') AS b0_347, CAST(b0_348, 'AggregateFunction(groupBitmap, UInt32)') AS b0_348, CAST(b0_349, 'AggregateFunction(groupBitmap, UInt32)') AS b0_349, CAST(b0_350, 'AggregateFunction(groupBitmap, UInt32)') AS b0_350, CAST(b0_351, 'AggregateFunction(groupBitmap, UInt32)') AS b0_351, CAST(b0_352, 'AggregateFunction(groupBitmap, UInt32)') AS b0_352, CAST(b0_353, 'AggregateFunction(groupBitmap, UInt32)') AS b0_353, CAST(b0_354, 'AggregateFunction(groupBitmap, UInt32)') AS b0_354, CAST(b0_355, 'AggregateFunction(groupBitmap, UInt32)') AS b0_355, CAST(b0_356, 'AggregateFunction(groupBitmap, UInt32)') AS b0_356, CAST(b0_357, 'AggregateFunction(groupBitmap, UInt32)') AS b0_357, CAST(b0_358, 'AggregateFunction(groupBitmap, UInt32)') AS b0_358, CAST(b0_359, 'AggregateFunction(groupBitmap, UInt32)') AS b0_359, CAST(b0_360, 'AggregateFunction(groupBitmap, UInt32)') AS b0_360, CAST(b0_361, 'AggregateFunction(groupBitmap, UInt32)') AS b0_361, CAST(b0_362, 'AggregateFunction(groupBitmap, UInt32)') AS b0_362, CAST(b0_363, 'AggregateFunction(groupBitmap, UInt32)') AS b0_363, CAST(b0_364, 'AggregateFunction(groupBitmap, UInt32)') AS b0_364, CAST(b0_365, 'AggregateFunction(groupBitmap, UInt32)') AS b0_365, CAST(b0_366, 'AggregateFunction(groupBitmap, UInt32)') AS b0_366, CAST(b0_367, 'AggregateFunction(groupBitmap, UInt32)') AS b0_367, CAST(b0_368, 'AggregateFunction(groupBitmap, UInt32)') AS b0_368, CAST(b0_369, 'AggregateFunction(groupBitmap, UInt32)') AS b0_369, CAST(b0_370, 'AggregateFunction(groupBitmap, UInt32)') AS b0_370, CAST(b0_371, 'AggregateFunction(groupBitmap, UInt32)') AS b0_371, CAST(b0_372, 'AggregateFunction(groupBitmap, UInt32)') AS b0_372, CAST(b0_373, 'AggregateFunction(groupBitmap, UInt32)') AS b0_373, CAST(b0_374, 'AggregateFunction(groupBitmap, UInt32)') AS b0_374, CAST(b0_375, 'AggregateFunction(groupBitmap, UInt32)') AS b0_375, CAST(b0_376, 'AggregateFunction(groupBitmap, UInt32)') AS b0_376, CAST(b0_377, 'AggregateFunction(groupBitmap, UInt32)') AS b0_377, CAST(b0_378, 'AggregateFunction(groupBitmap, UInt32)') AS b0_378, CAST(b0_379, 'AggregateFunction(groupBitmap, UInt32)') AS b0_379, CAST(b0_380, 'AggregateFunction(groupBitmap, UInt32)') AS b0_380, CAST(b0_381, 'AggregateFunction(groupBitmap, UInt32)') AS b0_381, CAST(b0_382, 'AggregateFunction(groupBitmap, UInt32)') AS b0_382, CAST(b0_383, 'AggregateFunction(groupBitmap, UInt32)') AS b0_383, CAST(b0_384, 'AggregateFunction(groupBitmap, UInt32)') AS b0_384, CAST(b0_385, 'AggregateFunction(groupBitmap, UInt32)') AS b0_385, CAST(b0_386, 'AggregateFunction(groupBitmap, UInt32)') AS b0_386, CAST(b0_387, 'AggregateFunction(groupBitmap, UInt32)') AS b0_387, CAST(b0_388, 'AggregateFunction(groupBitmap, UInt32)') AS b0_388, CAST(b0_389, 'AggregateFunction(groupBitmap, UInt32)') AS b0_389, CAST(b0_390, 'AggregateFunction(groupBitmap, UInt32)') AS b0_390, CAST(b0_391, 'AggregateFunction(groupBitmap, UInt32)') AS b0_391, CAST(b0_392, 'AggregateFunction(groupBitmap, UInt32)') AS b0_392, CAST(b0_393, 'AggregateFunction(groupBitmap, UInt32)') AS b0_393, CAST(b0_394, 'AggregateFunction(groupBitmap, UInt32)') AS b0_394, CAST(b0_395, 'AggregateFunction(groupBitmap, UInt32)') AS b0_395, CAST(b0_396, 'AggregateFunction(groupBitmap, UInt32)') AS b0_396, CAST(b0_397, 'AggregateFunction(groupBitmap, UInt32)') AS b0_397, CAST(b0_398, 'AggregateFunction(groupBitmap, UInt32)') AS b0_398, CAST(b0_399, 'AggregateFunction(groupBitmap, UInt32)') AS b0_399, CAST(b0_400, 'AggregateFunction(groupBitmap, UInt32)') AS b0_400, CAST(b0_401, 'AggregateFunction(groupBitmap, UInt32)') AS b0_401, CAST(b0_402, 'AggregateFunction(groupBitmap, UInt32)') AS b0_402, CAST(b0_403, 'AggregateFunction(groupBitmap, UInt32)') AS b0_403, CAST(b0_404, 'AggregateFunction(groupBitmap, UInt32)') AS b0_404, CAST(b0_405, 'AggregateFunction(groupBitmap, UInt32)') AS b0_405, CAST(b0_406, 'AggregateFunction(groupBitmap, UInt32)') AS b0_406, CAST(b0_407, 'AggregateFunction(groupBitmap, UInt32)') AS b0_407, CAST(b0_408, 'AggregateFunction(groupBitmap, UInt32)') AS b0_408, CAST(b0_409, 'AggregateFunction(groupBitmap, UInt32)') AS b0_409, CAST(b0_410, 'AggregateFunction(groupBitmap, UInt32)') AS b0_410, CAST(b0_411, 'AggregateFunction(groupBitmap, UInt32)') AS b0_411, CAST(b0_412, 'AggregateFunction(groupBitmap, UInt32)') AS b0_412, CAST(b0_413, 'AggregateFunction(groupBitmap, UInt32)') AS b0_413, CAST(b0_414, 'AggregateFunction(groupBitmap, UInt32)') AS b0_414, CAST(b0_415, 'AggregateFunction(groupBitmap, UInt32)') AS b0_415, CAST(b0_416, 'AggregateFunction(groupBitmap, UInt32)') AS b0_416, CAST(b0_417, 'AggregateFunction(groupBitmap, UInt32)') AS b0_417, CAST(b0_418, 'AggregateFunction(groupBitmap, UInt32)') AS b0_418, CAST(b0_419, 'AggregateFunction(groupBitmap, UInt32)') AS b0_419, CAST(b0_420, 'AggregateFunction(groupBitmap, UInt32)') AS b0_420, CAST(b0_421, 'AggregateFunction(groupBitmap, UInt32)') AS b0_421, CAST(b0_422, 'AggregateFunction(groupBitmap, UInt32)') AS b0_422, CAST(b0_423, 'AggregateFunction(groupBitmap, UInt32)') AS b0_423, CAST(b0_424, 'AggregateFunction(groupBitmap, UInt32)') AS b0_424, CAST(b0_425, 'AggregateFunction(groupBitmap, UInt32)') AS b0_425, CAST(b0_426, 'AggregateFunction(groupBitmap, UInt32)') AS b0_426, CAST(b0_427, 'AggregateFunction(groupBitmap, UInt32)') AS b0_427, CAST(b0_428, 'AggregateFunction(groupBitmap, UInt32)') AS b0_428, CAST(b0_429, 'AggregateFunction(groupBitmap, UInt32)') AS b0_429, CAST(b0_430, 'AggregateFunction(groupBitmap, UInt32)') AS b0_430, CAST(b0_431, 'AggregateFunction(groupBitmap, UInt32)') AS b0_431, CAST(b0_432, 'AggregateFunction(groupBitmap, UInt32)') AS b0_432, CAST(b0_433, 'AggregateFunction(groupBitmap, UInt32)') AS b0_433, CAST(b0_434, 'AggregateFunction(groupBitmap, UInt32)') AS b0_434, CAST(b0_435, 'AggregateFunction(groupBitmap, UInt32)') AS b0_435, CAST(b0_436, 'AggregateFunction(groupBitmap, UInt32)') AS b0_436, CAST(b0_437, 'AggregateFunction(groupBitmap, UInt32)') AS b0_437, CAST(b0_438, 'AggregateFunction(groupBitmap, UInt32)') AS b0_438, CAST(b0_439, 'AggregateFunction(groupBitmap, UInt32)') AS b0_439, CAST(b0_440, 'AggregateFunction(groupBitmap, UInt32)') AS b0_440, CAST(b0_441, 'AggregateFunction(groupBitmap, UInt32)') AS b0_441, CAST(b0_442, 'AggregateFunction(groupBitmap, UInt32)') AS b0_442, CAST(b0_443, 'AggregateFunction(groupBitmap, UInt32)') AS b0_443, CAST(b0_444, 'AggregateFunction(groupBitmap, UInt32)') AS b0_444, CAST(b0_445, 'AggregateFunction(groupBitmap, UInt32)') AS b0_445, CAST(b0_446, 'AggregateFunction(groupBitmap, UInt32)') AS b0_446, CAST(b0_447, 'AggregateFunction(groupBitmap, UInt32)') AS b0_447, CAST(b0_448, 'AggregateFunction(groupBitmap, UInt32)') AS b0_448, CAST(b0_449, 'AggregateFunction(groupBitmap, UInt32)') AS b0_449, CAST(b0_450, 'AggregateFunction(groupBitmap, UInt32)') AS b0_450, CAST(b0_451, 'AggregateFunction(groupBitmap, UInt32)') AS b0_451, CAST(b0_452, 'AggregateFunction(groupBitmap, UInt32)') AS b0_452, CAST(b0_453, 'AggregateFunction(groupBitmap, UInt32)') AS b0_453, CAST(b0_454, 'AggregateFunction(groupBitmap, UInt32)') AS b0_454, CAST(b0_455, 'AggregateFunction(groupBitmap, UInt32)') AS b0_455, CAST(b0_456, 'AggregateFunction(groupBitmap, UInt32)') AS b0_456, CAST(b0_457, 'AggregateFunction(groupBitmap, UInt32)') AS b0_457, CAST(b0_458, 'AggregateFunction(groupBitmap, UInt32)') AS b0_458, CAST(b0_459, 'AggregateFunction(groupBitmap, UInt32)') AS b0_459, CAST(b0_460, 'AggregateFunction(groupBitmap, UInt32)') AS b0_460, CAST(b0_461, 'AggregateFunction(groupBitmap, UInt32)') AS b0_461, CAST(b0_462, 'AggregateFunction(groupBitmap, UInt32)') AS b0_462, CAST(b0_463, 'AggregateFunction(groupBitmap, UInt32)') AS b0_463, CAST(b0_464, 'AggregateFunction(groupBitmap, UInt32)') AS b0_464, CAST(b0_465, 'AggregateFunction(groupBitmap, UInt32)') AS b0_465, CAST(b0_466, 'AggregateFunction(groupBitmap, UInt32)') AS b0_466, CAST(b0_467, 'AggregateFunction(groupBitmap, UInt32)') AS b0_467, CAST(b0_468, 'AggregateFunction(groupBitmap, UInt32)') AS b0_468, CAST(b0_469, 'AggregateFunction(groupBitmap, UInt32)') AS b0_469, CAST(b0_470, 'AggregateFunction(groupBitmap, UInt32)') AS b0_470, CAST(b0_471, 'AggregateFunction(groupBitmap, UInt32)') AS b0_471, CAST(b0_472, 'AggregateFunction(groupBitmap, UInt32)') AS b0_472, CAST(b0_473, 'AggregateFunction(groupBitmap, UInt32)') AS b0_473, CAST(b0_474, 'AggregateFunction(groupBitmap, UInt32)') AS b0_474, CAST(b0_475, 'AggregateFunction(groupBitmap, UInt32)') AS b0_475, CAST(b0_476, 'AggregateFunction(groupBitmap, UInt32)') AS b0_476, CAST(b0_477, 'AggregateFunction(groupBitmap, UInt32)') AS b0_477, CAST(b0_478, 'AggregateFunction(groupBitmap, UInt32)') AS b0_478, CAST(b0_479, 'AggregateFunction(groupBitmap, UInt32)') AS b0_479, CAST(b0_480, 'AggregateFunction(groupBitmap, UInt32)') AS b0_480, CAST(b0_481, 'AggregateFunction(groupBitmap, UInt32)') AS b0_481, CAST(b0_482, 'AggregateFunction(groupBitmap, UInt32)') AS b0_482, CAST(b0_483, 'AggregateFunction(groupBitmap, UInt32)') AS b0_483, CAST(b0_484, 'AggregateFunction(groupBitmap, UInt32)') AS b0_484, CAST(b0_485, 'AggregateFunction(groupBitmap, UInt32)') AS b0_485, CAST(b0_486, 'AggregateFunction(groupBitmap, UInt32)') AS b0_486, CAST(b0_487, 'AggregateFunction(groupBitmap, UInt32)') AS b0_487, CAST(b0_488, 'AggregateFunction(groupBitmap, UInt32)') AS b0_488, CAST(b0_489, 'AggregateFunction(groupBitmap, UInt32)') AS b0_489, CAST(b0_490, 'AggregateFunction(groupBitmap, UInt32)') AS b0_490, CAST(b0_491, 'AggregateFunction(groupBitmap, UInt32)') AS b0_491, CAST(b0_492, 'AggregateFunction(groupBitmap, UInt32)') AS b0_492, CAST(b0_493, 'AggregateFunction(groupBitmap, UInt32)') AS b0_493, CAST(b0_494, 'AggregateFunction(groupBitmap, UInt32)') AS b0_494, CAST(b0_495, 'AggregateFunction(groupBitmap, UInt32)') AS b0_495, CAST(b0_496, 'AggregateFunction(groupBitmap, UInt32)') AS b0_496, CAST(b0_497, 'AggregateFunction(groupBitmap, UInt32)') AS b0_497, CAST(b0_498, 'AggregateFunction(groupBitmap, UInt32)') AS b0_498, CAST(b0_499, 'AggregateFunction(groupBitmap, UInt32)') AS b0_499, CAST(b0_500, 'AggregateFunction(groupBitmap, UInt32)') AS b0_500, CAST(b0_501, 'AggregateFunction(groupBitmap, UInt32)') AS b0_501, CAST(b0_502, 'AggregateFunction(groupBitmap, UInt32)') AS b0_502, CAST(b0_503, 'AggregateFunction(groupBitmap, UInt32)') AS b0_503, CAST(b0_504, 'AggregateFunction(groupBitmap, UInt32)') AS b0_504, CAST(b0_505, 'AggregateFunction(groupBitmap, UInt32)') AS b0_505, CAST(b0_506, 'AggregateFunction(groupBitmap, UInt32)') AS b0_506, CAST(b0_507, 'AggregateFunction(groupBitmap, UInt32)') AS b0_507, CAST(b0_508, 'AggregateFunction(groupBitmap, UInt32)') AS b0_508, CAST(b0_509, 'AggregateFunction(groupBitmap, UInt32)') AS b0_509, CAST(b0_510, 'AggregateFunction(groupBitmap, UInt32)') AS b0_510, CAST(b0_511, 'AggregateFunction(groupBitmap, UInt32)') AS b0_511, CAST(b0_512, 'AggregateFunction(groupBitmap, UInt32)') AS b0_512, CAST(b0_513, 'AggregateFunction(groupBitmap, UInt32)') AS b0_513, CAST(b0_514, 'AggregateFunction(groupBitmap, UInt32)') AS b0_514, CAST(b0_515, 'AggregateFunction(groupBitmap, UInt32)') AS b0_515, CAST(b0_516, 'AggregateFunction(groupBitmap, UInt32)') AS b0_516, CAST(b0_517, 'AggregateFunction(groupBitmap, UInt32)') AS b0_517, CAST(b0_518, 'AggregateFunction(groupBitmap, UInt32)') AS b0_518, CAST(b0_519, 'AggregateFunction(groupBitmap, UInt32)') AS b0_519, CAST(b0_520, 'AggregateFunction(groupBitmap, UInt32)') AS b0_520, CAST(b0_521, 'AggregateFunction(groupBitmap, UInt32)') AS b0_521, CAST(b0_522, 'AggregateFunction(groupBitmap, UInt32)') AS b0_522, CAST(b0_523, 'AggregateFunction(groupBitmap, UInt32)') AS b0_523, CAST(b0_524, 'AggregateFunction(groupBitmap, UInt32)') AS b0_524, CAST(b0_525, 'AggregateFunction(groupBitmap, UInt32)') AS b0_525, CAST(b0_526, 'AggregateFunction(groupBitmap, UInt32)') AS b0_526, CAST(b0_527, 'AggregateFunction(groupBitmap, UInt32)') AS b0_527, CAST(b0_528, 'AggregateFunction(groupBitmap, UInt32)') AS b0_528, CAST(b0_529, 'AggregateFunction(groupBitmap, UInt32)') AS b0_529, CAST(b0_530, 'AggregateFunction(groupBitmap, UInt32)') AS b0_530, CAST(b0_531, 'AggregateFunction(groupBitmap, UInt32)') AS b0_531, CAST(b0_532, 'AggregateFunction(groupBitmap, UInt32)') AS b0_532, CAST(b0_533, 'AggregateFunction(groupBitmap, UInt32)') AS b0_533, CAST(b0_534, 'AggregateFunction(groupBitmap, UInt32)') AS b0_534, CAST(b0_535, 'AggregateFunction(groupBitmap, UInt32)') AS b0_535, CAST(b0_536, 'AggregateFunction(groupBitmap, UInt32)') AS b0_536, CAST(b0_537, 'AggregateFunction(groupBitmap, UInt32)') AS b0_537, CAST(b0_538, 'AggregateFunction(groupBitmap, UInt32)') AS b0_538, CAST(b0_539, 'AggregateFunction(groupBitmap, UInt32)') AS b0_539, CAST(b0_540, 'AggregateFunction(groupBitmap, UInt32)') AS b0_540, CAST(b0_541, 'AggregateFunction(groupBitmap, UInt32)') AS b0_541, CAST(b0_542, 'AggregateFunction(groupBitmap, UInt32)') AS b0_542, CAST(b0_543, 'AggregateFunction(groupBitmap, UInt32)') AS b0_543, CAST(b0_544, 'AggregateFunction(groupBitmap, UInt32)') AS b0_544, CAST(b0_545, 'AggregateFunction(groupBitmap, UInt32)') AS b0_545, CAST(b0_546, 'AggregateFunction(groupBitmap, UInt32)') AS b0_546, CAST(b0_547, 'AggregateFunction(groupBitmap, UInt32)') AS b0_547, CAST(b0_548, 'AggregateFunction(groupBitmap, UInt32)') AS b0_548, CAST(b0_549, 'AggregateFunction(groupBitmap, UInt32)') AS b0_549, CAST(b0_550, 'AggregateFunction(groupBitmap, UInt32)') AS b0_550, CAST(b0_551, 'AggregateFunction(groupBitmap, UInt32)') AS b0_551, CAST(b0_552, 'AggregateFunction(groupBitmap, UInt32)') AS b0_552, CAST(b0_553, 'AggregateFunction(groupBitmap, UInt32)') AS b0_553, CAST(b0_554, 'AggregateFunction(groupBitmap, UInt32)') AS b0_554, CAST(b0_555, 'AggregateFunction(groupBitmap, UInt32)') AS b0_555, CAST(b0_556, 'AggregateFunction(groupBitmap, UInt32)') AS b0_556, CAST(b0_557, 'AggregateFunction(groupBitmap, UInt32)') AS b0_557, CAST(b0_558, 'AggregateFunction(groupBitmap, UInt32)') AS b0_558, CAST(b0_559, 'AggregateFunction(groupBitmap, UInt32)') AS b0_559, CAST(b0_560, 'AggregateFunction(groupBitmap, UInt32)') AS b0_560, CAST(b0_561, 'AggregateFunction(groupBitmap, UInt32)') AS b0_561, CAST(b0_562, 'AggregateFunction(groupBitmap, UInt32)') AS b0_562, CAST(b0_563, 'AggregateFunction(groupBitmap, UInt32)') AS b0_563, CAST(b0_564, 'AggregateFunction(groupBitmap, UInt32)') AS b0_564, CAST(b0_565, 'AggregateFunction(groupBitmap, UInt32)') AS b0_565, CAST(b0_566, 'AggregateFunction(groupBitmap, UInt32)') AS b0_566, CAST(b0_567, 'AggregateFunction(groupBitmap, UInt32)') AS b0_567, CAST(b0_568, 'AggregateFunction(groupBitmap, UInt32)') AS b0_568, CAST(b0_569, 'AggregateFunction(groupBitmap, UInt32)') AS b0_569, CAST(b0_570, 'AggregateFunction(groupBitmap, UInt32)') AS b0_570, CAST(b0_571, 'AggregateFunction(groupBitmap, UInt32)') AS b0_571, CAST(b0_572, 'AggregateFunction(groupBitmap, UInt32)') AS b0_572, CAST(b0_573, 'AggregateFunction(groupBitmap, UInt32)') AS b0_573, CAST(b0_574, 'AggregateFunction(groupBitmap, UInt32)') AS b0_574, CAST(b0_575, 'AggregateFunction(groupBitmap, UInt32)') AS b0_575, CAST(b0_576, 'AggregateFunction(groupBitmap, UInt32)') AS b0_576, CAST(b0_577, 'AggregateFunction(groupBitmap, UInt32)') AS b0_577, CAST(b0_578, 'AggregateFunction(groupBitmap, UInt32)') AS b0_578, CAST(b0_579, 'AggregateFunction(groupBitmap, UInt32)') AS b0_579, CAST(b0_580, 'AggregateFunction(groupBitmap, UInt32)') AS b0_580, CAST(b0_581, 'AggregateFunction(groupBitmap, UInt32)') AS b0_581, CAST(b0_582, 'AggregateFunction(groupBitmap, UInt32)') AS b0_582, CAST(b0_583, 'AggregateFunction(groupBitmap, UInt32)') AS b0_583, CAST(b0_584, 'AggregateFunction(groupBitmap, UInt32)') AS b0_584, CAST(b0_585, 'AggregateFunction(groupBitmap, UInt32)') AS b0_585, CAST(b0_586, 'AggregateFunction(groupBitmap, UInt32)') AS b0_586, CAST(b0_587, 'AggregateFunction(groupBitmap, UInt32)') AS b0_587, CAST(b0_588, 'AggregateFunction(groupBitmap, UInt32)') AS b0_588, CAST(b0_589, 'AggregateFunction(groupBitmap, UInt32)') AS b0_589, CAST(b0_590, 'AggregateFunction(groupBitmap, UInt32)') AS b0_590, CAST(b0_591, 'AggregateFunction(groupBitmap, UInt32)') AS b0_591, CAST(b0_592, 'AggregateFunction(groupBitmap, UInt32)') AS b0_592, CAST(b0_593, 'AggregateFunction(groupBitmap, UInt32)') AS b0_593, CAST(b0_594, 'AggregateFunction(groupBitmap, UInt32)') AS b0_594, CAST(b0_595, 'AggregateFunction(groupBitmap, UInt32)') AS b0_595, CAST(b0_596, 'AggregateFunction(groupBitmap, UInt32)') AS b0_596, CAST(b0_597, 'AggregateFunction(groupBitmap, UInt32)') AS b0_597, CAST(b0_598, 'AggregateFunction(groupBitmap, UInt32)') AS b0_598, CAST(b0_599, 'AggregateFunction(groupBitmap, UInt32)') AS b0_599, CAST(b0_600, 'AggregateFunction(groupBitmap, UInt32)') AS b0_600, CAST(b0_601, 'AggregateFunction(groupBitmap, UInt32)') AS b0_601, CAST(b0_602, 'AggregateFunction(groupBitmap, UInt32)') AS b0_602, CAST(b0_603, 'AggregateFunction(groupBitmap, UInt32)') AS b0_603, CAST(b0_604, 'AggregateFunction(groupBitmap, UInt32)') AS b0_604, CAST(b0_605, 'AggregateFunction(groupBitmap, UInt32)') AS b0_605, CAST(b0_606, 'AggregateFunction(groupBitmap, UInt32)') AS b0_606, CAST(b0_607, 'AggregateFunction(groupBitmap, UInt32)') AS b0_607, CAST(b0_608, 'AggregateFunction(groupBitmap, UInt32)') AS b0_608, CAST(b0_609, 'AggregateFunction(groupBitmap, UInt32)') AS b0_609, CAST(b0_610, 'AggregateFunction(groupBitmap, UInt32)') AS b0_610, CAST(b0_611, 'AggregateFunction(groupBitmap, UInt32)') AS b0_611, CAST(b0_612, 'AggregateFunction(groupBitmap, UInt32)') AS b0_612, CAST(b0_613, 'AggregateFunction(groupBitmap, UInt32)') AS b0_613, CAST(b0_614, 'AggregateFunction(groupBitmap, UInt32)') AS b0_614, CAST(b0_615, 'AggregateFunction(groupBitmap, UInt32)') AS b0_615, CAST(b0_616, 'AggregateFunction(groupBitmap, UInt32)') AS b0_616, CAST(b0_617, 'AggregateFunction(groupBitmap, UInt32)') AS b0_617, CAST(b0_618, 'AggregateFunction(groupBitmap, UInt32)') AS b0_618, CAST(b0_619, 'AggregateFunction(groupBitmap, UInt32)') AS b0_619, CAST(b0_620, 'AggregateFunction(groupBitmap, UInt32)') AS b0_620, CAST(b0_621, 'AggregateFunction(groupBitmap, UInt32)') AS b0_621, CAST(b0_622, 'AggregateFunction(groupBitmap, UInt32)') AS b0_622, CAST(b0_623, 'AggregateFunction(groupBitmap, UInt32)') AS b0_623, CAST(b0_624, 'AggregateFunction(groupBitmap, UInt32)') AS b0_624, CAST(b0_625, 'AggregateFunction(groupBitmap, UInt32)') AS b0_625, CAST(b0_626, 'AggregateFunction(groupBitmap, UInt32)') AS b0_626, CAST(b0_627, 'AggregateFunction(groupBitmap, UInt32)') AS b0_627, CAST(b0_628, 'AggregateFunction(groupBitmap, UInt32)') AS b0_628, CAST(b0_629, 'AggregateFunction(groupBitmap, UInt32)') AS b0_629, CAST(b0_630, 'AggregateFunction(groupBitmap, UInt32)') AS b0_630, CAST(b0_631, 'AggregateFunction(groupBitmap, UInt32)') AS b0_631, CAST(b0_632, 'AggregateFunction(groupBitmap, UInt32)') AS b0_632, CAST(b0_633, 'AggregateFunction(groupBitmap, UInt32)') AS b0_633, CAST(b0_634, 'AggregateFunction(groupBitmap, UInt32)') AS b0_634, CAST(b0_635, 'AggregateFunction(groupBitmap, UInt32)') AS b0_635, CAST(b0_636, 'AggregateFunction(groupBitmap, UInt32)') AS b0_636, CAST(b0_637, 'AggregateFunction(groupBitmap, UInt32)') AS b0_637, CAST(b0_638, 'AggregateFunction(groupBitmap, UInt32)') AS b0_638, CAST(b0_639, 'AggregateFunction(groupBitmap, UInt32)') AS b0_639, CAST(b0_640, 'AggregateFunction(groupBitmap, UInt32)') AS b0_640, CAST(b0_641, 'AggregateFunction(groupBitmap, UInt32)') AS b0_641, CAST(b0_642, 'AggregateFunction(groupBitmap, UInt32)') AS b0_642, CAST(b0_643, 'AggregateFunction(groupBitmap, UInt32)') AS b0_643, CAST(b0_644, 'AggregateFunction(groupBitmap, UInt32)') AS b0_644, CAST(b0_645, 'AggregateFunction(groupBitmap, UInt32)') AS b0_645, CAST(b0_646, 'AggregateFunction(groupBitmap, UInt32)') AS b0_646, CAST(b0_647, 'AggregateFunction(groupBitmap, UInt32)') AS b0_647, CAST(b0_648, 'AggregateFunction(groupBitmap, UInt32)') AS b0_648, CAST(b0_649, 'AggregateFunction(groupBitmap, UInt32)') AS b0_649, CAST(b0_650, 'AggregateFunction(groupBitmap, UInt32)') AS b0_650, CAST(b0_651, 'AggregateFunction(groupBitmap, UInt32)') AS b0_651, CAST(b0_652, 'AggregateFunction(groupBitmap, UInt32)') AS b0_652, CAST(b0_653, 'AggregateFunction(groupBitmap, UInt32)') AS b0_653, CAST(b0_654, 'AggregateFunction(groupBitmap, UInt32)') AS b0_654, CAST(b0_655, 'AggregateFunction(groupBitmap, UInt32)') AS b0_655, CAST(b0_656, 'AggregateFunction(groupBitmap, UInt32)') AS b0_656, CAST(b0_657, 'AggregateFunction(groupBitmap, UInt32)') AS b0_657, CAST(b0_658, 'AggregateFunction(groupBitmap, UInt32)') AS b0_658, CAST(b0_659, 'AggregateFunction(groupBitmap, UInt32)') AS b0_659, CAST(b0_660, 'AggregateFunction(groupBitmap, UInt32)') AS b0_660, CAST(b0_661, 'AggregateFunction(groupBitmap, UInt32)') AS b0_661, CAST(b0_662, 'AggregateFunction(groupBitmap, UInt32)') AS b0_662, CAST(b0_663, 'AggregateFunction(groupBitmap, UInt32)') AS b0_663, CAST(b0_664, 'AggregateFunction(groupBitmap, UInt32)') AS b0_664, CAST(b0_665, 'AggregateFunction(groupBitmap, UInt32)') AS b0_665, CAST(b0_666, 'AggregateFunction(groupBitmap, UInt32)') AS b0_666, CAST(b0_667, 'AggregateFunction(groupBitmap, UInt32)') AS b0_667, CAST(b0_668, 'AggregateFunction(groupBitmap, UInt32)') AS b0_668, CAST(b0_669, 'AggregateFunction(groupBitmap, UInt32)') AS b0_669, CAST(b0_670, 'AggregateFunction(groupBitmap, UInt32)') AS b0_670, CAST(b0_671, 'AggregateFunction(groupBitmap, UInt32)') AS b0_671, CAST(b0_672, 'AggregateFunction(groupBitmap, UInt32)') AS b0_672, CAST(b0_673, 'AggregateFunction(groupBitmap, UInt32)') AS b0_673, CAST(b0_674, 'AggregateFunction(groupBitmap, UInt32)') AS b0_674, CAST(b0_675, 'AggregateFunction(groupBitmap, UInt32)') AS b0_675, CAST(b0_676, 'AggregateFunction(groupBitmap, UInt32)') AS b0_676, CAST(b0_677, 'AggregateFunction(groupBitmap, UInt32)') AS b0_677, CAST(b0_678, 'AggregateFunction(groupBitmap, UInt32)') AS b0_678, CAST(b0_679, 'AggregateFunction(groupBitmap, UInt32)') AS b0_679, CAST(b0_680, 'AggregateFunction(groupBitmap, UInt32)') AS b0_680, CAST(b0_681, 'AggregateFunction(groupBitmap, UInt32)') AS b0_681, CAST(b0_682, 'AggregateFunction(groupBitmap, UInt32)') AS b0_682, CAST(b0_683, 'AggregateFunction(groupBitmap, UInt32)') AS b0_683, CAST(b0_684, 'AggregateFunction(groupBitmap, UInt32)') AS b0_684, CAST(b0_685, 'AggregateFunction(groupBitmap, UInt32)') AS b0_685, CAST(b0_686, 'AggregateFunction(groupBitmap, UInt32)') AS b0_686, CAST(b0_687, 'AggregateFunction(groupBitmap, UInt32)') AS b0_687, CAST(b0_688, 'AggregateFunction(groupBitmap, UInt32)') AS b0_688, CAST(b0_689, 'AggregateFunction(groupBitmap, UInt32)') AS b0_689, CAST(b0_690, 'AggregateFunction(groupBitmap, UInt32)') AS b0_690, CAST(b0_691, 'AggregateFunction(groupBitmap, UInt32)') AS b0_691, CAST(b0_692, 'AggregateFunction(groupBitmap, UInt32)') AS b0_692, CAST(b0_693, 'AggregateFunction(groupBitmap, UInt32)') AS b0_693, CAST(b0_694, 'AggregateFunction(groupBitmap, UInt32)') AS b0_694, CAST(b0_695, 'AggregateFunction(groupBitmap, UInt32)') AS b0_695, CAST(b0_696, 'AggregateFunction(groupBitmap, UInt32)') AS b0_696, CAST(b0_697, 'AggregateFunction(groupBitmap, UInt32)') AS b0_697, CAST(b0_698, 'AggregateFunction(groupBitmap, UInt32)') AS b0_698, CAST(b0_699, 'AggregateFunction(groupBitmap, UInt32)') AS b0_699, CAST(b0_700, 'AggregateFunction(groupBitmap, UInt32)') AS b0_700, CAST(b0_701, 'AggregateFunction(groupBitmap, UInt32)') AS b0_701, CAST(b0_702, 'AggregateFunction(groupBitmap, UInt32)') AS b0_702, CAST(b0_703, 'AggregateFunction(groupBitmap, UInt32)') AS b0_703, CAST(b0_704, 'AggregateFunction(groupBitmap, UInt32)') AS b0_704, CAST(b0_705, 'AggregateFunction(groupBitmap, UInt32)') AS b0_705, CAST(b0_706, 'AggregateFunction(groupBitmap, UInt32)') AS b0_706, CAST(b0_707, 'AggregateFunction(groupBitmap, UInt32)') AS b0_707, CAST(b0_708, 'AggregateFunction(groupBitmap, UInt32)') AS b0_708, CAST(b0_709, 'AggregateFunction(groupBitmap, UInt32)') AS b0_709, CAST(b0_710, 'AggregateFunction(groupBitmap, UInt32)') AS b0_710, CAST(b0_711, 'AggregateFunction(groupBitmap, UInt32)') AS b0_711, CAST(b0_712, 'AggregateFunction(groupBitmap, UInt32)') AS b0_712, CAST(b0_713, 'AggregateFunction(groupBitmap, UInt32)') AS b0_713, CAST(b0_714, 'AggregateFunction(groupBitmap, UInt32)') AS b0_714, CAST(b0_715, 'AggregateFunction(groupBitmap, UInt32)') AS b0_715, CAST(b0_716, 'AggregateFunction(groupBitmap, UInt32)') AS b0_716, CAST(b0_717, 'AggregateFunction(groupBitmap, UInt32)') AS b0_717, CAST(b0_718, 'AggregateFunction(groupBitmap, UInt32)') AS b0_718, CAST(b0_719, 'AggregateFunction(groupBitmap, UInt32)') AS b0_719, CAST(b0_720, 'AggregateFunction(groupBitmap, UInt32)') AS b0_720, CAST(b0_721, 'AggregateFunction(groupBitmap, UInt32)') AS b0_721, CAST(b0_722, 'AggregateFunction(groupBitmap, UInt32)') AS b0_722, CAST(b0_723, 'AggregateFunction(groupBitmap, UInt32)') AS b0_723, CAST(b0_724, 'AggregateFunction(groupBitmap, UInt32)') AS b0_724, CAST(b0_725, 'AggregateFunction(groupBitmap, UInt32)') AS b0_725, CAST(b0_726, 'AggregateFunction(groupBitmap, UInt32)') AS b0_726, CAST(b0_727, 'AggregateFunction(groupBitmap, UInt32)') AS b0_727, CAST(b0_728, 'AggregateFunction(groupBitmap, UInt32)') AS b0_728, CAST(b0_729, 'AggregateFunction(groupBitmap, UInt32)') AS b0_729, CAST(b0_730, 'AggregateFunction(groupBitmap, UInt32)') AS b0_730, CAST(b0_731, 'AggregateFunction(groupBitmap, UInt32)') AS b0_731, CAST(b0_732, 'AggregateFunction(groupBitmap, UInt32)') AS b0_732, CAST(b0_733, 'AggregateFunction(groupBitmap, UInt32)') AS b0_733, CAST(b0_734, 'AggregateFunction(groupBitmap, UInt32)') AS b0_734, CAST(b0_735, 'AggregateFunction(groupBitmap, UInt32)') AS b0_735, CAST(b0_736, 'AggregateFunction(groupBitmap, UInt32)') AS b0_736, CAST(b0_737, 'AggregateFunction(groupBitmap, UInt32)') AS b0_737, CAST(b0_738, 'AggregateFunction(groupBitmap, UInt32)') AS b0_738, CAST(b0_739, 'AggregateFunction(groupBitmap, UInt32)') AS b0_739, CAST(b0_740, 'AggregateFunction(groupBitmap, UInt32)') AS b0_740, CAST(b0_741, 'AggregateFunction(groupBitmap, UInt32)') AS b0_741, CAST(b0_742, 'AggregateFunction(groupBitmap, UInt32)') AS b0_742, CAST(b0_743, 'AggregateFunction(groupBitmap, UInt32)') AS b0_743, CAST(b0_744, 'AggregateFunction(groupBitmap, UInt32)') AS b0_744, CAST(b0_745, 'AggregateFunction(groupBitmap, UInt32)') AS b0_745, CAST(b0_746, 'AggregateFunction(groupBitmap, UInt32)') AS b0_746, CAST(b0_747, 'AggregateFunction(groupBitmap, UInt32)') AS b0_747, CAST(b0_748, 'AggregateFunction(groupBitmap, UInt32)') AS b0_748, CAST(b0_749, 'AggregateFunction(groupBitmap, UInt32)') AS b0_749, CAST(b0_750, 'AggregateFunction(groupBitmap, UInt32)') AS b0_750, CAST(b0_751, 'AggregateFunction(groupBitmap, UInt32)') AS b0_751, CAST(b0_752, 'AggregateFunction(groupBitmap, UInt32)') AS b0_752, CAST(b0_753, 'AggregateFunction(groupBitmap, UInt32)') AS b0_753, CAST(b0_754, 'AggregateFunction(groupBitmap, UInt32)') AS b0_754, CAST(b0_755, 'AggregateFunction(groupBitmap, UInt32)') AS b0_755, CAST(b0_756, 'AggregateFunction(groupBitmap, UInt32)') AS b0_756, CAST(b0_757, 'AggregateFunction(groupBitmap, UInt32)') AS b0_757, CAST(b0_758, 'AggregateFunction(groupBitmap, UInt32)') AS b0_758, CAST(b0_759, 'AggregateFunction(groupBitmap, UInt32)') AS b0_759, CAST(b0_760, 'AggregateFunction(groupBitmap, UInt32)') AS b0_760, CAST(b0_761, 'AggregateFunction(groupBitmap, UInt32)') AS b0_761, CAST(b0_762, 'AggregateFunction(groupBitmap, UInt32)') AS b0_762, CAST(b0_763, 'AggregateFunction(groupBitmap, UInt32)') AS b0_763, CAST(b0_764, 'AggregateFunction(groupBitmap, UInt32)') AS b0_764, CAST(b0_765, 'AggregateFunction(groupBitmap, UInt32)') AS b0_765, CAST(b0_766, 'AggregateFunction(groupBitmap, UInt32)') AS b0_766, CAST(b0_767, 'AggregateFunction(groupBitmap, UInt32)') AS b0_767, CAST(b0_768, 'AggregateFunction(groupBitmap, UInt32)') AS b0_768, CAST(b0_769, 'AggregateFunction(groupBitmap, UInt32)') AS b0_769, CAST(b0_770, 'AggregateFunction(groupBitmap, UInt32)') AS b0_770, CAST(b0_771, 'AggregateFunction(groupBitmap, UInt32)') AS b0_771, CAST(b0_772, 'AggregateFunction(groupBitmap, UInt32)') AS b0_772, CAST(b0_773, 'AggregateFunction(groupBitmap, UInt32)') AS b0_773, CAST(b0_774, 'AggregateFunction(groupBitmap, UInt32)') AS b0_774, CAST(b0_775, 'AggregateFunction(groupBitmap, UInt32)') AS b0_775, CAST(b0_776, 'AggregateFunction(groupBitmap, UInt32)') AS b0_776, CAST(b0_777, 'AggregateFunction(groupBitmap, UInt32)') AS b0_777, CAST(b0_778, 'AggregateFunction(groupBitmap, UInt32)') AS b0_778, CAST(b0_779, 'AggregateFunction(groupBitmap, UInt32)') AS b0_779, CAST(b0_780, 'AggregateFunction(groupBitmap, UInt32)') AS b0_780, CAST(b0_781, 'AggregateFunction(groupBitmap, UInt32)') AS b0_781, CAST(b0_782, 'AggregateFunction(groupBitmap, UInt32)') AS b0_782, CAST(b0_783, 'AggregateFunction(groupBitmap, UInt32)') AS b0_783, CAST(b0_784, 'AggregateFunction(groupBitmap, UInt32)') AS b0_784, CAST(b0_785, 'AggregateFunction(groupBitmap, UInt32)') AS b0_785, CAST(b0_786, 'AggregateFunction(groupBitmap, UInt32)') AS b0_786, CAST(b0_787, 'AggregateFunction(groupBitmap, UInt32)') AS b0_787, CAST(b0_788, 'AggregateFunction(groupBitmap, UInt32)') AS b0_788, CAST(b0_789, 'AggregateFunction(groupBitmap, UInt32)') AS b0_789, CAST(b0_790, 'AggregateFunction(groupBitmap, UInt32)') AS b0_790, CAST(b0_791, 'AggregateFunction(groupBitmap, UInt32)') AS b0_791, CAST(b0_792, 'AggregateFunction(groupBitmap, UInt32)') AS b0_792, CAST(b0_793, 'AggregateFunction(groupBitmap, UInt32)') AS b0_793, CAST(b0_794, 'AggregateFunction(groupBitmap, UInt32)') AS b0_794, CAST(b0_795, 'AggregateFunction(groupBitmap, UInt32)') AS b0_795, CAST(b0_796, 'AggregateFunction(groupBitmap, UInt32)') AS b0_796, CAST(b0_797, 'AggregateFunction(groupBitmap, UInt32)') AS b0_797, CAST(b0_798, 'AggregateFunction(groupBitmap, UInt32)') AS b0_798, CAST(b0_799, 'AggregateFunction(groupBitmap, UInt32)') AS b0_799, CAST(b0_800, 'AggregateFunction(groupBitmap, UInt32)') AS b0_800, CAST(b0_801, 'AggregateFunction(groupBitmap, UInt32)') AS b0_801, CAST(b0_802, 'AggregateFunction(groupBitmap, UInt32)') AS b0_802, CAST(b0_803, 'AggregateFunction(groupBitmap, UInt32)') AS b0_803, CAST(b0_804, 'AggregateFunction(groupBitmap, UInt32)') AS b0_804, CAST(b0_805, 'AggregateFunction(groupBitmap, UInt32)') AS b0_805, CAST(b0_806, 'AggregateFunction(groupBitmap, UInt32)') AS b0_806, CAST(b0_807, 'AggregateFunction(groupBitmap, UInt32)') AS b0_807, CAST(b0_808, 'AggregateFunction(groupBitmap, UInt32)') AS b0_808, CAST(b0_809, 'AggregateFunction(groupBitmap, UInt32)') AS b0_809, CAST(b0_810, 'AggregateFunction(groupBitmap, UInt32)') AS b0_810, CAST(b0_811, 'AggregateFunction(groupBitmap, UInt32)') AS b0_811, CAST(b0_812, 'AggregateFunction(groupBitmap, UInt32)') AS b0_812, CAST(b0_813, 'AggregateFunction(groupBitmap, UInt32)') AS b0_813, CAST(b0_814, 'AggregateFunction(groupBitmap, UInt32)') AS b0_814, CAST(b0_815, 'AggregateFunction(groupBitmap, UInt32)') AS b0_815, CAST(b0_816, 'AggregateFunction(groupBitmap, UInt32)') AS b0_816, CAST(b0_817, 'AggregateFunction(groupBitmap, UInt32)') AS b0_817, CAST(b0_818, 'AggregateFunction(groupBitmap, UInt32)') AS b0_818, CAST(b0_819, 'AggregateFunction(groupBitmap, UInt32)') AS b0_819, CAST(b0_820, 'AggregateFunction(groupBitmap, UInt32)') AS b0_820, CAST(b0_821, 'AggregateFunction(groupBitmap, UInt32)') AS b0_821, CAST(b0_822, 'AggregateFunction(groupBitmap, UInt32)') AS b0_822, CAST(b0_823, 'AggregateFunction(groupBitmap, UInt32)') AS b0_823, CAST(b0_824, 'AggregateFunction(groupBitmap, UInt32)') AS b0_824, CAST(b0_825, 'AggregateFunction(groupBitmap, UInt32)') AS b0_825, CAST(b0_826, 'AggregateFunction(groupBitmap, UInt32)') AS b0_826, CAST(b0_827, 'AggregateFunction(groupBitmap, UInt32)') AS b0_827, CAST(b0_828, 'AggregateFunction(groupBitmap, UInt32)') AS b0_828, CAST(b0_829, 'AggregateFunction(groupBitmap, UInt32)') AS b0_829, CAST(b0_830, 'AggregateFunction(groupBitmap, UInt32)') AS b0_830, CAST(b0_831, 'AggregateFunction(groupBitmap, UInt32)') AS b0_831, CAST(b0_832, 'AggregateFunction(groupBitmap, UInt32)') AS b0_832, CAST(b0_833, 'AggregateFunction(groupBitmap, UInt32)') AS b0_833, CAST(b0_834, 'AggregateFunction(groupBitmap, UInt32)') AS b0_834, CAST(b0_835, 'AggregateFunction(groupBitmap, UInt32)') AS b0_835, CAST(b0_836, 'AggregateFunction(groupBitmap, UInt32)') AS b0_836, CAST(b0_837, 'AggregateFunction(groupBitmap, UInt32)') AS b0_837, CAST(b0_838, 'AggregateFunction(groupBitmap, UInt32)') AS b0_838, CAST(b0_839, 'AggregateFunction(groupBitmap, UInt32)') AS b0_839, CAST(b0_840, 'AggregateFunction(groupBitmap, UInt32)') AS b0_840, CAST(b0_841, 'AggregateFunction(groupBitmap, UInt32)') AS b0_841, CAST(b0_842, 'AggregateFunction(groupBitmap, UInt32)') AS b0_842, CAST(b0_843, 'AggregateFunction(groupBitmap, UInt32)') AS b0_843, CAST(b0_844, 'AggregateFunction(groupBitmap, UInt32)') AS b0_844, CAST(b0_845, 'AggregateFunction(groupBitmap, UInt32)') AS b0_845, CAST(b0_846, 'AggregateFunction(groupBitmap, UInt32)') AS b0_846, CAST(b0_847, 'AggregateFunction(groupBitmap, UInt32)') AS b0_847, CAST(b0_848, 'AggregateFunction(groupBitmap, UInt32)') AS b0_848, CAST(b0_849, 'AggregateFunction(groupBitmap, UInt32)') AS b0_849, CAST(b0_850, 'AggregateFunction(groupBitmap, UInt32)') AS b0_850, CAST(b0_851, 'AggregateFunction(groupBitmap, UInt32)') AS b0_851, CAST(b0_852, 'AggregateFunction(groupBitmap, UInt32)') AS b0_852, CAST(b0_853, 'AggregateFunction(groupBitmap, UInt32)') AS b0_853, CAST(b0_854, 'AggregateFunction(groupBitmap, UInt32)') AS b0_854, CAST(b0_855, 'AggregateFunction(groupBitmap, UInt32)') AS b0_855, CAST(b0_856, 'AggregateFunction(groupBitmap, UInt32)') AS b0_856, CAST(b0_857, 'AggregateFunction(groupBitmap, UInt32)') AS b0_857, CAST(b0_858, 'AggregateFunction(groupBitmap, UInt32)') AS b0_858, CAST(b0_859, 'AggregateFunction(groupBitmap, UInt32)') AS b0_859, CAST(b0_860, 'AggregateFunction(groupBitmap, UInt32)') AS b0_860, CAST(b0_861, 'AggregateFunction(groupBitmap, UInt32)') AS b0_861, CAST(b0_862, 'AggregateFunction(groupBitmap, UInt32)') AS b0_862, CAST(b0_863, 'AggregateFunction(groupBitmap, UInt32)') AS b0_863, CAST(b0_864, 'AggregateFunction(groupBitmap, UInt32)') AS b0_864, CAST(b0_865, 'AggregateFunction(groupBitmap, UInt32)') AS b0_865, CAST(b0_866, 'AggregateFunction(groupBitmap, UInt32)') AS b0_866, CAST(b0_867, 'AggregateFunction(groupBitmap, UInt32)') AS b0_867, CAST(b0_868, 'AggregateFunction(groupBitmap, UInt32)') AS b0_868, CAST(b0_869, 'AggregateFunction(groupBitmap, UInt32)') AS b0_869, CAST(b0_870, 'AggregateFunction(groupBitmap, UInt32)') AS b0_870, CAST(b0_871, 'AggregateFunction(groupBitmap, UInt32)') AS b0_871, CAST(b0_872, 'AggregateFunction(groupBitmap, UInt32)') AS b0_872, CAST(b0_873, 'AggregateFunction(groupBitmap, UInt32)') AS b0_873, CAST(b0_874, 'AggregateFunction(groupBitmap, UInt32)') AS b0_874, CAST(b0_875, 'AggregateFunction(groupBitmap, UInt32)') AS b0_875, CAST(b0_876, 'AggregateFunction(groupBitmap, UInt32)') AS b0_876, CAST(b0_877, 'AggregateFunction(groupBitmap, UInt32)') AS b0_877, CAST(b0_878, 'AggregateFunction(groupBitmap, UInt32)') AS b0_878, CAST(b0_879, 'AggregateFunction(groupBitmap, UInt32)') AS b0_879, CAST(b0_880, 'AggregateFunction(groupBitmap, UInt32)') AS b0_880, CAST(b0_881, 'AggregateFunction(groupBitmap, UInt32)') AS b0_881, CAST(b0_882, 'AggregateFunction(groupBitmap, UInt32)') AS b0_882, CAST(b0_883, 'AggregateFunction(groupBitmap, UInt32)') AS b0_883, CAST(b0_884, 'AggregateFunction(groupBitmap, UInt32)') AS b0_884, CAST(b0_885, 'AggregateFunction(groupBitmap, UInt32)') AS b0_885, CAST(b0_886, 'AggregateFunction(groupBitmap, UInt32)') AS b0_886, CAST(b0_887, 'AggregateFunction(groupBitmap, UInt32)') AS b0_887, CAST(b0_888, 'AggregateFunction(groupBitmap, UInt32)') AS b0_888, CAST(b0_889, 'AggregateFunction(groupBitmap, UInt32)') AS b0_889, CAST(b0_890, 'AggregateFunction(groupBitmap, UInt32)') AS b0_890, CAST(b0_891, 'AggregateFunction(groupBitmap, UInt32)') AS b0_891, CAST(b0_892, 'AggregateFunction(groupBitmap, UInt32)') AS b0_892, CAST(b0_893, 'AggregateFunction(groupBitmap, UInt32)') AS b0_893, CAST(b0_894, 'AggregateFunction(groupBitmap, UInt32)') AS b0_894, CAST(b0_895, 'AggregateFunction(groupBitmap, UInt32)') AS b0_895, CAST(b0_896, 'AggregateFunction(groupBitmap, UInt32)') AS b0_896, CAST(b0_897, 'AggregateFunction(groupBitmap, UInt32)') AS b0_897, CAST(b0_898, 'AggregateFunction(groupBitmap, UInt32)') AS b0_898, CAST(b0_899, 'AggregateFunction(groupBitmap, UInt32)') AS b0_899, CAST(b0_900, 'AggregateFunction(groupBitmap, UInt32)') AS b0_900, CAST(b0_901, 'AggregateFunction(groupBitmap, UInt32)') AS b0_901, CAST(b0_902, 'AggregateFunction(groupBitmap, UInt32)') AS b0_902, CAST(b0_903, 'AggregateFunction(groupBitmap, UInt32)') AS b0_903, CAST(b0_904, 'AggregateFunction(groupBitmap, UInt32)') AS b0_904, CAST(b0_905, 'AggregateFunction(groupBitmap, UInt32)') AS b0_905, CAST(b0_906, 'AggregateFunction(groupBitmap, UInt32)') AS b0_906, CAST(b0_907, 'AggregateFunction(groupBitmap, UInt32)') AS b0_907, CAST(b0_908, 'AggregateFunction(groupBitmap, UInt32)') AS b0_908, CAST(b0_909, 'AggregateFunction(groupBitmap, UInt32)') AS b0_909, CAST(b0_910, 'AggregateFunction(groupBitmap, UInt32)') AS b0_910, CAST(b0_911, 'AggregateFunction(groupBitmap, UInt32)') AS b0_911, CAST(b0_912, 'AggregateFunction(groupBitmap, UInt32)') AS b0_912, CAST(b0_913, 'AggregateFunction(groupBitmap, UInt32)') AS b0_913, CAST(b0_914, 'AggregateFunction(groupBitmap, UInt32)') AS b0_914, CAST(b0_915, 'AggregateFunction(groupBitmap, UInt32)') AS b0_915, CAST(b0_916, 'AggregateFunction(groupBitmap, UInt32)') AS b0_916, CAST(b0_917, 'AggregateFunction(groupBitmap, UInt32)') AS b0_917, CAST(b0_918, 'AggregateFunction(groupBitmap, UInt32)') AS b0_918, CAST(b0_919, 'AggregateFunction(groupBitmap, UInt32)') AS b0_919, CAST(b0_920, 'AggregateFunction(groupBitmap, UInt32)') AS b0_920, CAST(b0_921, 'AggregateFunction(groupBitmap, UInt32)') AS b0_921, CAST(b0_922, 'AggregateFunction(groupBitmap, UInt32)') AS b0_922, CAST(b0_923, 'AggregateFunction(groupBitmap, UInt32)') AS b0_923, CAST(b0_924, 'AggregateFunction(groupBitmap, UInt32)') AS b0_924, CAST(b0_925, 'AggregateFunction(groupBitmap, UInt32)') AS b0_925, CAST(b0_926, 'AggregateFunction(groupBitmap, UInt32)') AS b0_926, CAST(b0_927, 'AggregateFunction(groupBitmap, UInt32)') AS b0_927, CAST(b0_928, 'AggregateFunction(groupBitmap, UInt32)') AS b0_928, CAST(b0_929, 'AggregateFunction(groupBitmap, UInt32)') AS b0_929, CAST(b0_930, 'AggregateFunction(groupBitmap, UInt32)') AS b0_930, CAST(b0_931, 'AggregateFunction(groupBitmap, UInt32)') AS b0_931, CAST(b0_932, 'AggregateFunction(groupBitmap, UInt32)') AS b0_932, CAST(b0_933, 'AggregateFunction(groupBitmap, UInt32)') AS b0_933, CAST(b0_934, 'AggregateFunction(groupBitmap, UInt32)') AS b0_934, CAST(b0_935, 'AggregateFunction(groupBitmap, UInt32)') AS b0_935, CAST(b0_936, 'AggregateFunction(groupBitmap, UInt32)') AS b0_936, CAST(b0_937, 'AggregateFunction(groupBitmap, UInt32)') AS b0_937, CAST(b0_938, 'AggregateFunction(groupBitmap, UInt32)') AS b0_938, CAST(b0_939, 'AggregateFunction(groupBitmap, UInt32)') AS b0_939, CAST(b0_940, 'AggregateFunction(groupBitmap, UInt32)') AS b0_940, CAST(b0_941, 'AggregateFunction(groupBitmap, UInt32)') AS b0_941, CAST(b0_942, 'AggregateFunction(groupBitmap, UInt32)') AS b0_942, CAST(b0_943, 'AggregateFunction(groupBitmap, UInt32)') AS b0_943, CAST(b0_944, 'AggregateFunction(groupBitmap, UInt32)') AS b0_944, CAST(b0_945, 'AggregateFunction(groupBitmap, UInt32)') AS b0_945, CAST(b0_946, 'AggregateFunction(groupBitmap, UInt32)') AS b0_946, CAST(b0_947, 'AggregateFunction(groupBitmap, UInt32)') AS b0_947, CAST(b0_948, 'AggregateFunction(groupBitmap, UInt32)') AS b0_948, CAST(b0_949, 'AggregateFunction(groupBitmap, UInt32)') AS b0_949, CAST(b0_950, 'AggregateFunction(groupBitmap, UInt32)') AS b0_950, CAST(b0_951, 'AggregateFunction(groupBitmap, UInt32)') AS b0_951, CAST(b0_952, 'AggregateFunction(groupBitmap, UInt32)') AS b0_952, CAST(b0_953, 'AggregateFunction(groupBitmap, UInt32)') AS b0_953, CAST(b0_954, 'AggregateFunction(groupBitmap, UInt32)') AS b0_954, CAST(b0_955, 'AggregateFunction(groupBitmap, UInt32)') AS b0_955, CAST(b0_956, 'AggregateFunction(groupBitmap, UInt32)') AS b0_956, CAST(b0_957, 'AggregateFunction(groupBitmap, UInt32)') AS b0_957, CAST(b0_958, 'AggregateFunction(groupBitmap, UInt32)') AS b0_958, CAST(b0_959, 'AggregateFunction(groupBitmap, UInt32)') AS b0_959, CAST(b0_960, 'AggregateFunction(groupBitmap, UInt32)') AS b0_960, CAST(b0_961, 'AggregateFunction(groupBitmap, UInt32)') AS b0_961, CAST(b0_962, 'AggregateFunction(groupBitmap, UInt32)') AS b0_962, CAST(b0_963, 'AggregateFunction(groupBitmap, UInt32)') AS b0_963, CAST(b0_964, 'AggregateFunction(groupBitmap, UInt32)') AS b0_964, CAST(b0_965, 'AggregateFunction(groupBitmap, UInt32)') AS b0_965, CAST(b0_966, 'AggregateFunction(groupBitmap, UInt32)') AS b0_966, CAST(b0_967, 'AggregateFunction(groupBitmap, UInt32)') AS b0_967, CAST(b0_968, 'AggregateFunction(groupBitmap, UInt32)') AS b0_968, CAST(b0_969, 'AggregateFunction(groupBitmap, UInt32)') AS b0_969, CAST(b0_970, 'AggregateFunction(groupBitmap, UInt32)') AS b0_970, CAST(b0_971, 'AggregateFunction(groupBitmap, UInt32)') AS b0_971, CAST(b0_972, 'AggregateFunction(groupBitmap, UInt32)') AS b0_972, CAST(b0_973, 'AggregateFunction(groupBitmap, UInt32)') AS b0_973, CAST(b0_974, 'AggregateFunction(groupBitmap, UInt32)') AS b0_974, CAST(b0_975, 'AggregateFunction(groupBitmap, UInt32)') AS b0_975, CAST(b0_976, 'AggregateFunction(groupBitmap, UInt32)') AS b0_976, CAST(b0_977, 'AggregateFunction(groupBitmap, UInt32)') AS b0_977, CAST(b0_978, 'AggregateFunction(groupBitmap, UInt32)') AS b0_978, CAST(b0_979, 'AggregateFunction(groupBitmap, UInt32)') AS b0_979, CAST(b0_980, 'AggregateFunction(groupBitmap, UInt32)') AS b0_980, CAST(b0_981, 'AggregateFunction(groupBitmap, UInt32)') AS b0_981, CAST(b0_982, 'AggregateFunction(groupBitmap, UInt32)') AS b0_982, CAST(b0_983, 'AggregateFunction(groupBitmap, UInt32)') AS b0_983, CAST(b0_984, 'AggregateFunction(groupBitmap, UInt32)') AS b0_984, CAST(b0_985, 'AggregateFunction(groupBitmap, UInt32)') AS b0_985, CAST(b0_986, 'AggregateFunction(groupBitmap, UInt32)') AS b0_986, CAST(b0_987, 'AggregateFunction(groupBitmap, UInt32)') AS b0_987, CAST(b0_988, 'AggregateFunction(groupBitmap, UInt32)') AS b0_988, CAST(b0_989, 'AggregateFunction(groupBitmap, UInt32)') AS b0_989, CAST(b0_990, 'AggregateFunction(groupBitmap, UInt32)') AS b0_990, CAST(b0_991, 'AggregateFunction(groupBitmap, UInt32)') AS b0_991, CAST(b0_992, 'AggregateFunction(groupBitmap, UInt32)') AS b0_992, CAST(b0_993, 'AggregateFunction(groupBitmap, UInt32)') AS b0_993, CAST(b0_994, 'AggregateFunction(groupBitmap, UInt32)') AS b0_994, CAST(b0_995, 'AggregateFunction(groupBitmap, UInt32)') AS b0_995, CAST(b0_996, 'AggregateFunction(groupBitmap, UInt32)') AS b0_996, CAST(b0_997, 'AggregateFunction(groupBitmap, UInt32)') AS b0_997, CAST(b0_998, 'AggregateFunction(groupBitmap, UInt32)') AS b0_998 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 3) AS b0_3, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 4) AS b0_4, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 5) AS b0_5, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 6) AS b0_6, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 7) AS b0_7, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 8) AS b0_8, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 9) AS b0_9, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 10) AS b0_10, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 11) AS b0_11, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 12) AS b0_12, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 13) AS b0_13, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 14) AS b0_14, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 15) AS b0_15, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 16) AS b0_16, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 17) AS b0_17, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 18) AS b0_18, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 19) AS b0_19, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 20) AS b0_20, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 21) AS b0_21, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 22) AS b0_22, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 23) AS b0_23, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 24) AS b0_24, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 25) AS b0_25, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 26) AS b0_26, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 27) AS b0_27, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 28) AS b0_28, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 29) AS b0_29, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 30) AS b0_30, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 31) AS b0_31, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 32) AS b0_32, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 33) AS b0_33, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 34) AS b0_34, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 35) AS b0_35, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 36) AS b0_36, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 37) AS b0_37, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 38) AS b0_38, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 39) AS b0_39, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 40) AS b0_40, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 41) AS b0_41, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 42) AS b0_42, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 43) AS b0_43, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 44) AS b0_44, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 45) AS b0_45, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 46) AS b0_46, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 47) AS b0_47, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 48) AS b0_48, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 49) AS b0_49, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 50) AS b0_50, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 51) AS b0_51, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 52) AS b0_52, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 53) AS b0_53, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 54) AS b0_54, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 55) AS b0_55, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 56) AS b0_56, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 57) AS b0_57, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 58) AS b0_58, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 59) AS b0_59, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 60) AS b0_60, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 61) AS b0_61, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 62) AS b0_62, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 63) AS b0_63, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 64) AS b0_64, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 65) AS b0_65, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 66) AS b0_66, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 67) AS b0_67, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 68) AS b0_68, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 69) AS b0_69, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 70) AS b0_70, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 71) AS b0_71, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 72) AS b0_72, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 73) AS b0_73, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 74) AS b0_74, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 75) AS b0_75, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 76) AS b0_76, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 77) AS b0_77, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 78) AS b0_78, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 79) AS b0_79, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 80) AS b0_80, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 81) AS b0_81, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 82) AS b0_82, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 83) AS b0_83, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 84) AS b0_84, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 85) AS b0_85, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 86) AS b0_86, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 87) AS b0_87, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 88) AS b0_88, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 89) AS b0_89, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 90) AS b0_90, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 91) AS b0_91, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 92) AS b0_92, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 93) AS b0_93, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 94) AS b0_94, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 95) AS b0_95, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 96) AS b0_96, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 97) AS b0_97, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 98) AS b0_98, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 99) AS b0_99, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 100) AS b0_100, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 101) AS b0_101, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 102) AS b0_102, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 103) AS b0_103, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 104) AS b0_104, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 105) AS b0_105, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 106) AS b0_106, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 107) AS b0_107, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 108) AS b0_108, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 109) AS b0_109, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 110) AS b0_110, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 111) AS b0_111, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 112) AS b0_112, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 113) AS b0_113, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 114) AS b0_114, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 115) AS b0_115, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 116) AS b0_116, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 117) AS b0_117, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 118) AS b0_118, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 119) AS b0_119, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 120) AS b0_120, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 121) AS b0_121, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 122) AS b0_122, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 123) AS b0_123, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 124) AS b0_124, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 125) AS b0_125, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 126) AS b0_126, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 127) AS b0_127, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 128) AS b0_128, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 129) AS b0_129, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 130) AS b0_130, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 131) AS b0_131, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 132) AS b0_132, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 133) AS b0_133, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 134) AS b0_134, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 135) AS b0_135, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 136) AS b0_136, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 137) AS b0_137, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 138) AS b0_138, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 139) AS b0_139, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 140) AS b0_140, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 141) AS b0_141, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 142) AS b0_142, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 143) AS b0_143, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 144) AS b0_144, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 145) AS b0_145, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 146) AS b0_146, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 147) AS b0_147, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 148) AS b0_148, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 149) AS b0_149, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 150) AS b0_150, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 151) AS b0_151, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 152) AS b0_152, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 153) AS b0_153, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 154) AS b0_154, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 155) AS b0_155, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 156) AS b0_156, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 157) AS b0_157, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 158) AS b0_158, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 159) AS b0_159, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 160) AS b0_160, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 161) AS b0_161, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 162) AS b0_162, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 163) AS b0_163, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 164) AS b0_164, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 165) AS b0_165, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 166) AS b0_166, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 167) AS b0_167, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 168) AS b0_168, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 169) AS b0_169, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 170) AS b0_170, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 171) AS b0_171, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 172) AS b0_172, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 173) AS b0_173, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 174) AS b0_174, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 175) AS b0_175, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 176) AS b0_176, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 177) AS b0_177, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 178) AS b0_178, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 179) AS b0_179, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 180) AS b0_180, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 181) AS b0_181, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 182) AS b0_182, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 183) AS b0_183, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 184) AS b0_184, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 185) AS b0_185, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 186) AS b0_186, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 187) AS b0_187, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 188) AS b0_188, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 189) AS b0_189, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 190) AS b0_190, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 191) AS b0_191, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 192) AS b0_192, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 193) AS b0_193, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 194) AS b0_194, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 195) AS b0_195, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 196) AS b0_196, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 197) AS b0_197, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 198) AS b0_198, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 199) AS b0_199, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 200) AS b0_200, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 201) AS b0_201, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 202) AS b0_202, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 203) AS b0_203, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 204) AS b0_204, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 205) AS b0_205, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 206) AS b0_206, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 207) AS b0_207, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 208) AS b0_208, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 209) AS b0_209, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 210) AS b0_210, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 211) AS b0_211, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 212) AS b0_212, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 213) AS b0_213, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 214) AS b0_214, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 215) AS b0_215, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 216) AS b0_216, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 217) AS b0_217, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 218) AS b0_218, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 219) AS b0_219, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 220) AS b0_220, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 221) AS b0_221, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 222) AS b0_222, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 223) AS b0_223, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 224) AS b0_224, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 225) AS b0_225, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 226) AS b0_226, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 227) AS b0_227, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 228) AS b0_228, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 229) AS b0_229, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 230) AS b0_230, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 231) AS b0_231, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 232) AS b0_232, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 233) AS b0_233, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 234) AS b0_234, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 235) AS b0_235, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 236) AS b0_236, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 237) AS b0_237, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 238) AS b0_238, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 239) AS b0_239, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 240) AS b0_240, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 241) AS b0_241, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 242) AS b0_242, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 243) AS b0_243, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 244) AS b0_244, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 245) AS b0_245, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 246) AS b0_246, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 247) AS b0_247, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 248) AS b0_248, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 249) AS b0_249, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 250) AS b0_250, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 251) AS b0_251, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 252) AS b0_252, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 253) AS b0_253, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 254) AS b0_254, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 255) AS b0_255, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 256) AS b0_256, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 257) AS b0_257, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 258) AS b0_258, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 259) AS b0_259, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 260) AS b0_260, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 261) AS b0_261, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 262) AS b0_262, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 263) AS b0_263, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 264) AS b0_264, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 265) AS b0_265, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 266) AS b0_266, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 267) AS b0_267, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 268) AS b0_268, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 269) AS b0_269, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 270) AS b0_270, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 271) AS b0_271, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 272) AS b0_272, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 273) AS b0_273, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 274) AS b0_274, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 275) AS b0_275, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 276) AS b0_276, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 277) AS b0_277, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 278) AS b0_278, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 279) AS b0_279, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 280) AS b0_280, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 281) AS b0_281, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 282) AS b0_282, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 283) AS b0_283, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 284) AS b0_284, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 285) AS b0_285, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 286) AS b0_286, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 287) AS b0_287, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 288) AS b0_288, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 289) AS b0_289, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 290) AS b0_290, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 291) AS b0_291, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 292) AS b0_292, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 293) AS b0_293, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 294) AS b0_294, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 295) AS b0_295, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 296) AS b0_296, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 297) AS b0_297, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 298) AS b0_298, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 299) AS b0_299, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 300) AS b0_300, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 301) AS b0_301, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 302) AS b0_302, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 303) AS b0_303, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 304) AS b0_304, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 305) AS b0_305, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 306) AS b0_306, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 307) AS b0_307, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 308) AS b0_308, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 309) AS b0_309, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 310) AS b0_310, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 311) AS b0_311, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 312) AS b0_312, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 313) AS b0_313, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 314) AS b0_314, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 315) AS b0_315, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 316) AS b0_316, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 317) AS b0_317, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 318) AS b0_318, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 319) AS b0_319, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 320) AS b0_320, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 321) AS b0_321, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 322) AS b0_322, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 323) AS b0_323, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 324) AS b0_324, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 325) AS b0_325, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 326) AS b0_326, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 327) AS b0_327, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 328) AS b0_328, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 329) AS b0_329, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 330) AS b0_330, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 331) AS b0_331, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 332) AS b0_332, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 333) AS b0_333, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 334) AS b0_334, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 335) AS b0_335, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 336) AS b0_336, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 337) AS b0_337, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 338) AS b0_338, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 339) AS b0_339, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 340) AS b0_340, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 341) AS b0_341, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 342) AS b0_342, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 343) AS b0_343, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 344) AS b0_344, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 345) AS b0_345, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 346) AS b0_346, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 347) AS b0_347, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 348) AS b0_348, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 349) AS b0_349, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 350) AS b0_350, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 351) AS b0_351, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 352) AS b0_352, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 353) AS b0_353, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 354) AS b0_354, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 355) AS b0_355, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 356) AS b0_356, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 357) AS b0_357, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 358) AS b0_358, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 359) AS b0_359, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 360) AS b0_360, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 361) AS b0_361, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 362) AS b0_362, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 363) AS b0_363, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 364) AS b0_364, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 365) AS b0_365, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 366) AS b0_366, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 367) AS b0_367, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 368) AS b0_368, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 369) AS b0_369, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 370) AS b0_370, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 371) AS b0_371, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 372) AS b0_372, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 373) AS b0_373, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 374) AS b0_374, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 375) AS b0_375, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 376) AS b0_376, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 377) AS b0_377, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 378) AS b0_378, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 379) AS b0_379, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 380) AS b0_380, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 381) AS b0_381, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 382) AS b0_382, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 383) AS b0_383, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 384) AS b0_384, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 385) AS b0_385, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 386) AS b0_386, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 387) AS b0_387, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 388) AS b0_388, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 389) AS b0_389, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 390) AS b0_390, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 391) AS b0_391, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 392) AS b0_392, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 393) AS b0_393, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 394) AS b0_394, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 395) AS b0_395, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 396) AS b0_396, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 397) AS b0_397, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 398) AS b0_398, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 399) AS b0_399, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 400) AS b0_400, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 401) AS b0_401, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 402) AS b0_402, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 403) AS b0_403, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 404) AS b0_404, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 405) AS b0_405, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 406) AS b0_406, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 407) AS b0_407, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 408) AS b0_408, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 409) AS b0_409, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 410) AS b0_410, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 411) AS b0_411, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 412) AS b0_412, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 413) AS b0_413, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 414) AS b0_414, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 415) AS b0_415, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 416) AS b0_416, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 417) AS b0_417, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 418) AS b0_418, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 419) AS b0_419, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 420) AS b0_420, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 421) AS b0_421, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 422) AS b0_422, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 423) AS b0_423, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 424) AS b0_424, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 425) AS b0_425, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 426) AS b0_426, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 427) AS b0_427, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 428) AS b0_428, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 429) AS b0_429, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 430) AS b0_430, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 431) AS b0_431, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 432) AS b0_432, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 433) AS b0_433, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 434) AS b0_434, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 435) AS b0_435, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 436) AS b0_436, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 437) AS b0_437, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 438) AS b0_438, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 439) AS b0_439, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 440) AS b0_440, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 441) AS b0_441, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 442) AS b0_442, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 443) AS b0_443, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 444) AS b0_444, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 445) AS b0_445, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 446) AS b0_446, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 447) AS b0_447, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 448) AS b0_448, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 449) AS b0_449, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 450) AS b0_450, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 451) AS b0_451, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 452) AS b0_452, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 453) AS b0_453, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 454) AS b0_454, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 455) AS b0_455, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 456) AS b0_456, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 457) AS b0_457, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 458) AS b0_458, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 459) AS b0_459, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 460) AS b0_460, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 461) AS b0_461, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 462) AS b0_462, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 463) AS b0_463, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 464) AS b0_464, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 465) AS b0_465, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 466) AS b0_466, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 467) AS b0_467, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 468) AS b0_468, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 469) AS b0_469, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 470) AS b0_470, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 471) AS b0_471, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 472) AS b0_472, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 473) AS b0_473, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 474) AS b0_474, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 475) AS b0_475, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 476) AS b0_476, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 477) AS b0_477, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 478) AS b0_478, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 479) AS b0_479, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 480) AS b0_480, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 481) AS b0_481, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 482) AS b0_482, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 483) AS b0_483, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 484) AS b0_484, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 485) AS b0_485, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 486) AS b0_486, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 487) AS b0_487, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 488) AS b0_488, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 489) AS b0_489, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 490) AS b0_490, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 491) AS b0_491, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 492) AS b0_492, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 493) AS b0_493, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 494) AS b0_494, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 495) AS b0_495, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 496) AS b0_496, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 497) AS b0_497, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 498) AS b0_498, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 499) AS b0_499, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 500) AS b0_500, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 501) AS b0_501, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 502) AS b0_502, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 503) AS b0_503, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 504) AS b0_504, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 505) AS b0_505, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 506) AS b0_506, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 507) AS b0_507, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 508) AS b0_508, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 509) AS b0_509, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 510) AS b0_510, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 511) AS b0_511, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 512) AS b0_512, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 513) AS b0_513, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 514) AS b0_514, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 515) AS b0_515, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 516) AS b0_516, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 517) AS b0_517, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 518) AS b0_518, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 519) AS b0_519, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 520) AS b0_520, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 521) AS b0_521, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 522) AS b0_522, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 523) AS b0_523, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 524) AS b0_524, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 525) AS b0_525, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 526) AS b0_526, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 527) AS b0_527, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 528) AS b0_528, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 529) AS b0_529, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 530) AS b0_530, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 531) AS b0_531, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 532) AS b0_532, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 533) AS b0_533, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 534) AS b0_534, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 535) AS b0_535, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 536) AS b0_536, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 537) AS b0_537, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 538) AS b0_538, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 539) AS b0_539, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 540) AS b0_540, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 541) AS b0_541, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 542) AS b0_542, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 543) AS b0_543, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 544) AS b0_544, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 545) AS b0_545, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 546) AS b0_546, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 547) AS b0_547, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 548) AS b0_548, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 549) AS b0_549, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 550) AS b0_550, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 551) AS b0_551, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 552) AS b0_552, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 553) AS b0_553, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 554) AS b0_554, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 555) AS b0_555, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 556) AS b0_556, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 557) AS b0_557, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 558) AS b0_558, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 559) AS b0_559, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 560) AS b0_560, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 561) AS b0_561, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 562) AS b0_562, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 563) AS b0_563, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 564) AS b0_564, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 565) AS b0_565, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 566) AS b0_566, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 567) AS b0_567, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 568) AS b0_568, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 569) AS b0_569, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 570) AS b0_570, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 571) AS b0_571, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 572) AS b0_572, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 573) AS b0_573, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 574) AS b0_574, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 575) AS b0_575, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 576) AS b0_576, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 577) AS b0_577, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 578) AS b0_578, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 579) AS b0_579, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 580) AS b0_580, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 581) AS b0_581, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 582) AS b0_582, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 583) AS b0_583, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 584) AS b0_584, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 585) AS b0_585, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 586) AS b0_586, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 587) AS b0_587, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 588) AS b0_588, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 589) AS b0_589, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 590) AS b0_590, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 591) AS b0_591, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 592) AS b0_592, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 593) AS b0_593, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 594) AS b0_594, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 595) AS b0_595, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 596) AS b0_596, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 597) AS b0_597, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 598) AS b0_598, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 599) AS b0_599, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 600) AS b0_600, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 601) AS b0_601, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 602) AS b0_602, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 603) AS b0_603, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 604) AS b0_604, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 605) AS b0_605, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 606) AS b0_606, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 607) AS b0_607, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 608) AS b0_608, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 609) AS b0_609, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 610) AS b0_610, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 611) AS b0_611, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 612) AS b0_612, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 613) AS b0_613, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 614) AS b0_614, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 615) AS b0_615, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 616) AS b0_616, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 617) AS b0_617, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 618) AS b0_618, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 619) AS b0_619, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 620) AS b0_620, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 621) AS b0_621, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 622) AS b0_622, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 623) AS b0_623, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 624) AS b0_624, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 625) AS b0_625, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 626) AS b0_626, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 627) AS b0_627, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 628) AS b0_628, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 629) AS b0_629, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 630) AS b0_630, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 631) AS b0_631, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 632) AS b0_632, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 633) AS b0_633, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 634) AS b0_634, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 635) AS b0_635, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 636) AS b0_636, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 637) AS b0_637, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 638) AS b0_638, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 639) AS b0_639, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 640) AS b0_640, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 641) AS b0_641, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 642) AS b0_642, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 643) AS b0_643, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 644) AS b0_644, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 645) AS b0_645, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 646) AS b0_646, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 647) AS b0_647, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 648) AS b0_648, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 649) AS b0_649, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 650) AS b0_650, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 651) AS b0_651, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 652) AS b0_652, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 653) AS b0_653, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 654) AS b0_654, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 655) AS b0_655, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 656) AS b0_656, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 657) AS b0_657, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 658) AS b0_658, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 659) AS b0_659, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 660) AS b0_660, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 661) AS b0_661, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 662) AS b0_662, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 663) AS b0_663, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 664) AS b0_664, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 665) AS b0_665, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 666) AS b0_666, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 667) AS b0_667, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 668) AS b0_668, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 669) AS b0_669, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 670) AS b0_670, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 671) AS b0_671, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 672) AS b0_672, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 673) AS b0_673, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 674) AS b0_674, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 675) AS b0_675, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 676) AS b0_676, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 677) AS b0_677, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 678) AS b0_678, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 679) AS b0_679, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 680) AS b0_680, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 681) AS b0_681, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 682) AS b0_682, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 683) AS b0_683, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 684) AS b0_684, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 685) AS b0_685, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 686) AS b0_686, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 687) AS b0_687, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 688) AS b0_688, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 689) AS b0_689, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 690) AS b0_690, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 691) AS b0_691, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 692) AS b0_692, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 693) AS b0_693, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 694) AS b0_694, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 695) AS b0_695, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 696) AS b0_696, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 697) AS b0_697, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 698) AS b0_698, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 699) AS b0_699, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 700) AS b0_700, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 701) AS b0_701, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 702) AS b0_702, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 703) AS b0_703, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 704) AS b0_704, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 705) AS b0_705, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 706) AS b0_706, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 707) AS b0_707, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 708) AS b0_708, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 709) AS b0_709, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 710) AS b0_710, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 711) AS b0_711, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 712) AS b0_712, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 713) AS b0_713, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 714) AS b0_714, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 715) AS b0_715, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 716) AS b0_716, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 717) AS b0_717, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 718) AS b0_718, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 719) AS b0_719, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 720) AS b0_720, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 721) AS b0_721, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 722) AS b0_722, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 723) AS b0_723, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 724) AS b0_724, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 725) AS b0_725, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 726) AS b0_726, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 727) AS b0_727, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 728) AS b0_728, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 729) AS b0_729, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 730) AS b0_730, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 731) AS b0_731, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 732) AS b0_732, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 733) AS b0_733, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 734) AS b0_734, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 735) AS b0_735, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 736) AS b0_736, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 737) AS b0_737, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 738) AS b0_738, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 739) AS b0_739, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 740) AS b0_740, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 741) AS b0_741, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 742) AS b0_742, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 743) AS b0_743, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 744) AS b0_744, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 745) AS b0_745, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 746) AS b0_746, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 747) AS b0_747, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 748) AS b0_748, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 749) AS b0_749, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 750) AS b0_750, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 751) AS b0_751, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 752) AS b0_752, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 753) AS b0_753, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 754) AS b0_754, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 755) AS b0_755, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 756) AS b0_756, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 757) AS b0_757, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 758) AS b0_758, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 759) AS b0_759, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 760) AS b0_760, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 761) AS b0_761, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 762) AS b0_762, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 763) AS b0_763, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 764) AS b0_764, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 765) AS b0_765, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 766) AS b0_766, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 767) AS b0_767, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 768) AS b0_768, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 769) AS b0_769, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 770) AS b0_770, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 771) AS b0_771, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 772) AS b0_772, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 773) AS b0_773, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 774) AS b0_774, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 775) AS b0_775, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 776) AS b0_776, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 777) AS b0_777, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 778) AS b0_778, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 779) AS b0_779, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 780) AS b0_780, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 781) AS b0_781, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 782) AS b0_782, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 783) AS b0_783, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 784) AS b0_784, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 785) AS b0_785, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 786) AS b0_786, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 787) AS b0_787, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 788) AS b0_788, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 789) AS b0_789, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 790) AS b0_790, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 791) AS b0_791, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 792) AS b0_792, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 793) AS b0_793, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 794) AS b0_794, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 795) AS b0_795, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 796) AS b0_796, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 797) AS b0_797, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 798) AS b0_798, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 799) AS b0_799, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 800) AS b0_800, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 801) AS b0_801, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 802) AS b0_802, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 803) AS b0_803, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 804) AS b0_804, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 805) AS b0_805, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 806) AS b0_806, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 807) AS b0_807, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 808) AS b0_808, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 809) AS b0_809, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 810) AS b0_810, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 811) AS b0_811, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 812) AS b0_812, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 813) AS b0_813, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 814) AS b0_814, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 815) AS b0_815, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 816) AS b0_816, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 817) AS b0_817, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 818) AS b0_818, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 819) AS b0_819, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 820) AS b0_820, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 821) AS b0_821, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 822) AS b0_822, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 823) AS b0_823, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 824) AS b0_824, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 825) AS b0_825, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 826) AS b0_826, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 827) AS b0_827, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 828) AS b0_828, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 829) AS b0_829, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 830) AS b0_830, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 831) AS b0_831, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 832) AS b0_832, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 833) AS b0_833, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 834) AS b0_834, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 835) AS b0_835, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 836) AS b0_836, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 837) AS b0_837, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 838) AS b0_838, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 839) AS b0_839, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 840) AS b0_840, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 841) AS b0_841, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 842) AS b0_842, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 843) AS b0_843, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 844) AS b0_844, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 845) AS b0_845, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 846) AS b0_846, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 847) AS b0_847, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 848) AS b0_848, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 849) AS b0_849, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 850) AS b0_850, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 851) AS b0_851, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 852) AS b0_852, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 853) AS b0_853, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 854) AS b0_854, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 855) AS b0_855, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 856) AS b0_856, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 857) AS b0_857, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 858) AS b0_858, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 859) AS b0_859, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 860) AS b0_860, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 861) AS b0_861, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 862) AS b0_862, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 863) AS b0_863, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 864) AS b0_864, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 865) AS b0_865, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 866) AS b0_866, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 867) AS b0_867, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 868) AS b0_868, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 869) AS b0_869, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 870) AS b0_870, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 871) AS b0_871, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 872) AS b0_872, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 873) AS b0_873, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 874) AS b0_874, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 875) AS b0_875, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 876) AS b0_876, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 877) AS b0_877, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 878) AS b0_878, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 879) AS b0_879, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 880) AS b0_880, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 881) AS b0_881, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 882) AS b0_882, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 883) AS b0_883, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 884) AS b0_884, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 885) AS b0_885, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 886) AS b0_886, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 887) AS b0_887, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 888) AS b0_888, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 889) AS b0_889, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 890) AS b0_890, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 891) AS b0_891, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 892) AS b0_892, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 893) AS b0_893, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 894) AS b0_894, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 895) AS b0_895, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 896) AS b0_896, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 897) AS b0_897, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 898) AS b0_898, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 899) AS b0_899, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 900) AS b0_900, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 901) AS b0_901, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 902) AS b0_902, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 903) AS b0_903, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 904) AS b0_904, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 905) AS b0_905, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 906) AS b0_906, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 907) AS b0_907, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 908) AS b0_908, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 909) AS b0_909, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 910) AS b0_910, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 911) AS b0_911, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 912) AS b0_912, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 913) AS b0_913, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 914) AS b0_914, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 915) AS b0_915, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 916) AS b0_916, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 917) AS b0_917, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 918) AS b0_918, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 919) AS b0_919, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 920) AS b0_920, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 921) AS b0_921, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 922) AS b0_922, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 923) AS b0_923, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 924) AS b0_924, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 925) AS b0_925, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 926) AS b0_926, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 927) AS b0_927, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 928) AS b0_928, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 929) AS b0_929, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 930) AS b0_930, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 931) AS b0_931, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 932) AS b0_932, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 933) AS b0_933, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 934) AS b0_934, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 935) AS b0_935, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 936) AS b0_936, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 937) AS b0_937, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 938) AS b0_938, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 939) AS b0_939, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 940) AS b0_940, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 941) AS b0_941, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 942) AS b0_942, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 943) AS b0_943, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 944) AS b0_944, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 945) AS b0_945, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 946) AS b0_946, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 947) AS b0_947, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 948) AS b0_948, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 949) AS b0_949, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 950) AS b0_950, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 951) AS b0_951, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 952) AS b0_952, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 953) AS b0_953, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 954) AS b0_954, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 955) AS b0_955, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 956) AS b0_956, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 957) AS b0_957, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 958) AS b0_958, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 959) AS b0_959, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 960) AS b0_960, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 961) AS b0_961, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 962) AS b0_962, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 963) AS b0_963, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 964) AS b0_964, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 965) AS b0_965, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 966) AS b0_966, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 967) AS b0_967, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 968) AS b0_968, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 969) AS b0_969, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 970) AS b0_970, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 971) AS b0_971, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 972) AS b0_972, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 973) AS b0_973, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 974) AS b0_974, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 975) AS b0_975, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 976) AS b0_976, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 977) AS b0_977, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 978) AS b0_978, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 979) AS b0_979, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 980) AS b0_980, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 981) AS b0_981, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 982) AS b0_982, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 983) AS b0_983, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 984) AS b0_984, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 985) AS b0_985, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 986) AS b0_986, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 987) AS b0_987, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 988) AS b0_988, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 989) AS b0_989, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 990) AS b0_990, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 991) AS b0_991, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 992) AS b0_992, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 993) AS b0_993, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 994) AS b0_994, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 995) AS b0_995, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 996) AS b0_996, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 997) AS b0_997, groupBitmapIfState(row_id, (intDiv(value, 1) % 1000) <= 998) AS b0_998 FROM bitmapbench_4d0e7edb5a73.raw_1000);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b0_3))/2, length(hex(b0_4))/2, length(hex(b0_5))/2, length(hex(b0_6))/2, length(hex(b0_7))/2, length(hex(b0_8))/2, length(hex(b0_9))/2, length(hex(b0_10))/2, length(hex(b0_11))/2, length(hex(b0_12))/2, length(hex(b0_13))/2, length(hex(b0_14))/2, length(hex(b0_15))/2, length(hex(b0_16))/2, length(hex(b0_17))/2, length(hex(b0_18))/2, length(hex(b0_19))/2, length(hex(b0_20))/2, length(hex(b0_21))/2, length(hex(b0_22))/2, length(hex(b0_23))/2, length(hex(b0_24))/2, length(hex(b0_25))/2, length(hex(b0_26))/2, length(hex(b0_27))/2, length(hex(b0_28))/2, length(hex(b0_29))/2, length(hex(b0_30))/2, length(hex(b0_31))/2, length(hex(b0_32))/2, length(hex(b0_33))/2, length(hex(b0_34))/2, length(hex(b0_35))/2, length(hex(b0_36))/2, length(hex(b0_37))/2, length(hex(b0_38))/2, length(hex(b0_39))/2, length(hex(b0_40))/2, length(hex(b0_41))/2, length(hex(b0_42))/2, length(hex(b0_43))/2, length(hex(b0_44))/2, length(hex(b0_45))/2, length(hex(b0_46))/2, length(hex(b0_47))/2, length(hex(b0_48))/2, length(hex(b0_49))/2, length(hex(b0_50))/2, length(hex(b0_51))/2, length(hex(b0_52))/2, length(hex(b0_53))/2, length(hex(b0_54))/2, length(hex(b0_55))/2, length(hex(b0_56))/2, length(hex(b0_57))/2, length(hex(b0_58))/2, length(hex(b0_59))/2, length(hex(b0_60))/2, length(hex(b0_61))/2, length(hex(b0_62))/2, length(hex(b0_63))/2, length(hex(b0_64))/2, length(hex(b0_65))/2, length(hex(b0_66))/2, length(hex(b0_67))/2, length(hex(b0_68))/2, length(hex(b0_69))/2, length(hex(b0_70))/2, length(hex(b0_71))/2, length(hex(b0_72))/2, length(hex(b0_73))/2, length(hex(b0_74))/2, length(hex(b0_75))/2, length(hex(b0_76))/2, length(hex(b0_77))/2, length(hex(b0_78))/2, length(hex(b0_79))/2, length(hex(b0_80))/2, length(hex(b0_81))/2, length(hex(b0_82))/2, length(hex(b0_83))/2, length(hex(b0_84))/2, length(hex(b0_85))/2, length(hex(b0_86))/2, length(hex(b0_87))/2, length(hex(b0_88))/2, length(hex(b0_89))/2, length(hex(b0_90))/2, length(hex(b0_91))/2, length(hex(b0_92))/2, length(hex(b0_93))/2, length(hex(b0_94))/2, length(hex(b0_95))/2, length(hex(b0_96))/2, length(hex(b0_97))/2, length(hex(b0_98))/2, length(hex(b0_99))/2, length(hex(b0_100))/2, length(hex(b0_101))/2, length(hex(b0_102))/2, length(hex(b0_103))/2, length(hex(b0_104))/2, length(hex(b0_105))/2, length(hex(b0_106))/2, length(hex(b0_107))/2, length(hex(b0_108))/2, length(hex(b0_109))/2, length(hex(b0_110))/2, length(hex(b0_111))/2, length(hex(b0_112))/2, length(hex(b0_113))/2, length(hex(b0_114))/2, length(hex(b0_115))/2, length(hex(b0_116))/2, length(hex(b0_117))/2, length(hex(b0_118))/2, length(hex(b0_119))/2, length(hex(b0_120))/2, length(hex(b0_121))/2, length(hex(b0_122))/2, length(hex(b0_123))/2, length(hex(b0_124))/2, length(hex(b0_125))/2, length(hex(b0_126))/2, length(hex(b0_127))/2, length(hex(b0_128))/2, length(hex(b0_129))/2, length(hex(b0_130))/2, length(hex(b0_131))/2, length(hex(b0_132))/2, length(hex(b0_133))/2, length(hex(b0_134))/2, length(hex(b0_135))/2, length(hex(b0_136))/2, length(hex(b0_137))/2, length(hex(b0_138))/2, length(hex(b0_139))/2, length(hex(b0_140))/2, length(hex(b0_141))/2, length(hex(b0_142))/2, length(hex(b0_143))/2, length(hex(b0_144))/2, length(hex(b0_145))/2, length(hex(b0_146))/2, length(hex(b0_147))/2, length(hex(b0_148))/2, length(hex(b0_149))/2, length(hex(b0_150))/2, length(hex(b0_151))/2, length(hex(b0_152))/2, length(hex(b0_153))/2, length(hex(b0_154))/2, length(hex(b0_155))/2, length(hex(b0_156))/2, length(hex(b0_157))/2, length(hex(b0_158))/2, length(hex(b0_159))/2, length(hex(b0_160))/2, length(hex(b0_161))/2, length(hex(b0_162))/2, length(hex(b0_163))/2, length(hex(b0_164))/2, length(hex(b0_165))/2, length(hex(b0_166))/2, length(hex(b0_167))/2, length(hex(b0_168))/2, length(hex(b0_169))/2, length(hex(b0_170))/2, length(hex(b0_171))/2, length(hex(b0_172))/2, length(hex(b0_173))/2, length(hex(b0_174))/2, length(hex(b0_175))/2, length(hex(b0_176))/2, length(hex(b0_177))/2, length(hex(b0_178))/2, length(hex(b0_179))/2, length(hex(b0_180))/2, length(hex(b0_181))/2, length(hex(b0_182))/2, length(hex(b0_183))/2, length(hex(b0_184))/2, length(hex(b0_185))/2, length(hex(b0_186))/2, length(hex(b0_187))/2, length(hex(b0_188))/2, length(hex(b0_189))/2, length(hex(b0_190))/2, length(hex(b0_191))/2, length(hex(b0_192))/2, length(hex(b0_193))/2, length(hex(b0_194))/2, length(hex(b0_195))/2, length(hex(b0_196))/2, length(hex(b0_197))/2, length(hex(b0_198))/2, length(hex(b0_199))/2, length(hex(b0_200))/2, length(hex(b0_201))/2, length(hex(b0_202))/2, length(hex(b0_203))/2, length(hex(b0_204))/2, length(hex(b0_205))/2, length(hex(b0_206))/2, length(hex(b0_207))/2, length(hex(b0_208))/2, length(hex(b0_209))/2, length(hex(b0_210))/2, length(hex(b0_211))/2, length(hex(b0_212))/2, length(hex(b0_213))/2, length(hex(b0_214))/2, length(hex(b0_215))/2, length(hex(b0_216))/2, length(hex(b0_217))/2, length(hex(b0_218))/2, length(hex(b0_219))/2, length(hex(b0_220))/2, length(hex(b0_221))/2, length(hex(b0_222))/2, length(hex(b0_223))/2, length(hex(b0_224))/2, length(hex(b0_225))/2, length(hex(b0_226))/2, length(hex(b0_227))/2, length(hex(b0_228))/2, length(hex(b0_229))/2, length(hex(b0_230))/2, length(hex(b0_231))/2, length(hex(b0_232))/2, length(hex(b0_233))/2, length(hex(b0_234))/2, length(hex(b0_235))/2, length(hex(b0_236))/2, length(hex(b0_237))/2, length(hex(b0_238))/2, length(hex(b0_239))/2, length(hex(b0_240))/2, length(hex(b0_241))/2, length(hex(b0_242))/2, length(hex(b0_243))/2, length(hex(b0_244))/2, length(hex(b0_245))/2, length(hex(b0_246))/2, length(hex(b0_247))/2, length(hex(b0_248))/2, length(hex(b0_249))/2, length(hex(b0_250))/2, length(hex(b0_251))/2, length(hex(b0_252))/2, length(hex(b0_253))/2, length(hex(b0_254))/2, length(hex(b0_255))/2, length(hex(b0_256))/2, length(hex(b0_257))/2, length(hex(b0_258))/2, length(hex(b0_259))/2, length(hex(b0_260))/2, length(hex(b0_261))/2, length(hex(b0_262))/2, length(hex(b0_263))/2, length(hex(b0_264))/2, length(hex(b0_265))/2, length(hex(b0_266))/2, length(hex(b0_267))/2, length(hex(b0_268))/2, length(hex(b0_269))/2, length(hex(b0_270))/2, length(hex(b0_271))/2, length(hex(b0_272))/2, length(hex(b0_273))/2, length(hex(b0_274))/2, length(hex(b0_275))/2, length(hex(b0_276))/2, length(hex(b0_277))/2, length(hex(b0_278))/2, length(hex(b0_279))/2, length(hex(b0_280))/2, length(hex(b0_281))/2, length(hex(b0_282))/2, length(hex(b0_283))/2, length(hex(b0_284))/2, length(hex(b0_285))/2, length(hex(b0_286))/2, length(hex(b0_287))/2, length(hex(b0_288))/2, length(hex(b0_289))/2, length(hex(b0_290))/2, length(hex(b0_291))/2, length(hex(b0_292))/2, length(hex(b0_293))/2, length(hex(b0_294))/2, length(hex(b0_295))/2, length(hex(b0_296))/2, length(hex(b0_297))/2, length(hex(b0_298))/2, length(hex(b0_299))/2, length(hex(b0_300))/2, length(hex(b0_301))/2, length(hex(b0_302))/2, length(hex(b0_303))/2, length(hex(b0_304))/2, length(hex(b0_305))/2, length(hex(b0_306))/2, length(hex(b0_307))/2, length(hex(b0_308))/2, length(hex(b0_309))/2, length(hex(b0_310))/2, length(hex(b0_311))/2, length(hex(b0_312))/2, length(hex(b0_313))/2, length(hex(b0_314))/2, length(hex(b0_315))/2, length(hex(b0_316))/2, length(hex(b0_317))/2, length(hex(b0_318))/2, length(hex(b0_319))/2, length(hex(b0_320))/2, length(hex(b0_321))/2, length(hex(b0_322))/2, length(hex(b0_323))/2, length(hex(b0_324))/2, length(hex(b0_325))/2, length(hex(b0_326))/2, length(hex(b0_327))/2, length(hex(b0_328))/2, length(hex(b0_329))/2, length(hex(b0_330))/2, length(hex(b0_331))/2, length(hex(b0_332))/2, length(hex(b0_333))/2, length(hex(b0_334))/2, length(hex(b0_335))/2, length(hex(b0_336))/2, length(hex(b0_337))/2, length(hex(b0_338))/2, length(hex(b0_339))/2, length(hex(b0_340))/2, length(hex(b0_341))/2, length(hex(b0_342))/2, length(hex(b0_343))/2, length(hex(b0_344))/2, length(hex(b0_345))/2, length(hex(b0_346))/2, length(hex(b0_347))/2, length(hex(b0_348))/2, length(hex(b0_349))/2, length(hex(b0_350))/2, length(hex(b0_351))/2, length(hex(b0_352))/2, length(hex(b0_353))/2, length(hex(b0_354))/2, length(hex(b0_355))/2, length(hex(b0_356))/2, length(hex(b0_357))/2, length(hex(b0_358))/2, length(hex(b0_359))/2, length(hex(b0_360))/2, length(hex(b0_361))/2, length(hex(b0_362))/2, length(hex(b0_363))/2, length(hex(b0_364))/2, length(hex(b0_365))/2, length(hex(b0_366))/2, length(hex(b0_367))/2, length(hex(b0_368))/2, length(hex(b0_369))/2, length(hex(b0_370))/2, length(hex(b0_371))/2, length(hex(b0_372))/2, length(hex(b0_373))/2, length(hex(b0_374))/2, length(hex(b0_375))/2, length(hex(b0_376))/2, length(hex(b0_377))/2, length(hex(b0_378))/2, length(hex(b0_379))/2, length(hex(b0_380))/2, length(hex(b0_381))/2, length(hex(b0_382))/2, length(hex(b0_383))/2, length(hex(b0_384))/2, length(hex(b0_385))/2, length(hex(b0_386))/2, length(hex(b0_387))/2, length(hex(b0_388))/2, length(hex(b0_389))/2, length(hex(b0_390))/2, length(hex(b0_391))/2, length(hex(b0_392))/2, length(hex(b0_393))/2, length(hex(b0_394))/2, length(hex(b0_395))/2, length(hex(b0_396))/2, length(hex(b0_397))/2, length(hex(b0_398))/2, length(hex(b0_399))/2, length(hex(b0_400))/2, length(hex(b0_401))/2, length(hex(b0_402))/2, length(hex(b0_403))/2, length(hex(b0_404))/2, length(hex(b0_405))/2, length(hex(b0_406))/2, length(hex(b0_407))/2, length(hex(b0_408))/2, length(hex(b0_409))/2, length(hex(b0_410))/2, length(hex(b0_411))/2, length(hex(b0_412))/2, length(hex(b0_413))/2, length(hex(b0_414))/2, length(hex(b0_415))/2, length(hex(b0_416))/2, length(hex(b0_417))/2, length(hex(b0_418))/2, length(hex(b0_419))/2, length(hex(b0_420))/2, length(hex(b0_421))/2, length(hex(b0_422))/2, length(hex(b0_423))/2, length(hex(b0_424))/2, length(hex(b0_425))/2, length(hex(b0_426))/2, length(hex(b0_427))/2, length(hex(b0_428))/2, length(hex(b0_429))/2, length(hex(b0_430))/2, length(hex(b0_431))/2, length(hex(b0_432))/2, length(hex(b0_433))/2, length(hex(b0_434))/2, length(hex(b0_435))/2, length(hex(b0_436))/2, length(hex(b0_437))/2, length(hex(b0_438))/2, length(hex(b0_439))/2, length(hex(b0_440))/2, length(hex(b0_441))/2, length(hex(b0_442))/2, length(hex(b0_443))/2, length(hex(b0_444))/2, length(hex(b0_445))/2, length(hex(b0_446))/2, length(hex(b0_447))/2, length(hex(b0_448))/2, length(hex(b0_449))/2, length(hex(b0_450))/2, length(hex(b0_451))/2, length(hex(b0_452))/2, length(hex(b0_453))/2, length(hex(b0_454))/2, length(hex(b0_455))/2, length(hex(b0_456))/2, length(hex(b0_457))/2, length(hex(b0_458))/2, length(hex(b0_459))/2, length(hex(b0_460))/2, length(hex(b0_461))/2, length(hex(b0_462))/2, length(hex(b0_463))/2, length(hex(b0_464))/2, length(hex(b0_465))/2, length(hex(b0_466))/2, length(hex(b0_467))/2, length(hex(b0_468))/2, length(hex(b0_469))/2, length(hex(b0_470))/2, length(hex(b0_471))/2, length(hex(b0_472))/2, length(hex(b0_473))/2, length(hex(b0_474))/2, length(hex(b0_475))/2, length(hex(b0_476))/2, length(hex(b0_477))/2, length(hex(b0_478))/2, length(hex(b0_479))/2, length(hex(b0_480))/2, length(hex(b0_481))/2, length(hex(b0_482))/2, length(hex(b0_483))/2, length(hex(b0_484))/2, length(hex(b0_485))/2, length(hex(b0_486))/2, length(hex(b0_487))/2, length(hex(b0_488))/2, length(hex(b0_489))/2, length(hex(b0_490))/2, length(hex(b0_491))/2, length(hex(b0_492))/2, length(hex(b0_493))/2, length(hex(b0_494))/2, length(hex(b0_495))/2, length(hex(b0_496))/2, length(hex(b0_497))/2, length(hex(b0_498))/2, length(hex(b0_499))/2, length(hex(b0_500))/2, length(hex(b0_501))/2, length(hex(b0_502))/2, length(hex(b0_503))/2, length(hex(b0_504))/2, length(hex(b0_505))/2, length(hex(b0_506))/2, length(hex(b0_507))/2, length(hex(b0_508))/2, length(hex(b0_509))/2, length(hex(b0_510))/2, length(hex(b0_511))/2, length(hex(b0_512))/2, length(hex(b0_513))/2, length(hex(b0_514))/2, length(hex(b0_515))/2, length(hex(b0_516))/2, length(hex(b0_517))/2, length(hex(b0_518))/2, length(hex(b0_519))/2, length(hex(b0_520))/2, length(hex(b0_521))/2, length(hex(b0_522))/2, length(hex(b0_523))/2, length(hex(b0_524))/2, length(hex(b0_525))/2, length(hex(b0_526))/2, length(hex(b0_527))/2, length(hex(b0_528))/2, length(hex(b0_529))/2, length(hex(b0_530))/2, length(hex(b0_531))/2, length(hex(b0_532))/2, length(hex(b0_533))/2, length(hex(b0_534))/2, length(hex(b0_535))/2, length(hex(b0_536))/2, length(hex(b0_537))/2, length(hex(b0_538))/2, length(hex(b0_539))/2, length(hex(b0_540))/2, length(hex(b0_541))/2, length(hex(b0_542))/2, length(hex(b0_543))/2, length(hex(b0_544))/2, length(hex(b0_545))/2, length(hex(b0_546))/2, length(hex(b0_547))/2, length(hex(b0_548))/2, length(hex(b0_549))/2, length(hex(b0_550))/2, length(hex(b0_551))/2, length(hex(b0_552))/2, length(hex(b0_553))/2, length(hex(b0_554))/2, length(hex(b0_555))/2, length(hex(b0_556))/2, length(hex(b0_557))/2, length(hex(b0_558))/2, length(hex(b0_559))/2, length(hex(b0_560))/2, length(hex(b0_561))/2, length(hex(b0_562))/2, length(hex(b0_563))/2, length(hex(b0_564))/2, length(hex(b0_565))/2, length(hex(b0_566))/2, length(hex(b0_567))/2, length(hex(b0_568))/2, length(hex(b0_569))/2, length(hex(b0_570))/2, length(hex(b0_571))/2, length(hex(b0_572))/2, length(hex(b0_573))/2, length(hex(b0_574))/2, length(hex(b0_575))/2, length(hex(b0_576))/2, length(hex(b0_577))/2, length(hex(b0_578))/2, length(hex(b0_579))/2, length(hex(b0_580))/2, length(hex(b0_581))/2, length(hex(b0_582))/2, length(hex(b0_583))/2, length(hex(b0_584))/2, length(hex(b0_585))/2, length(hex(b0_586))/2, length(hex(b0_587))/2, length(hex(b0_588))/2, length(hex(b0_589))/2, length(hex(b0_590))/2, length(hex(b0_591))/2, length(hex(b0_592))/2, length(hex(b0_593))/2, length(hex(b0_594))/2, length(hex(b0_595))/2, length(hex(b0_596))/2, length(hex(b0_597))/2, length(hex(b0_598))/2, length(hex(b0_599))/2, length(hex(b0_600))/2, length(hex(b0_601))/2, length(hex(b0_602))/2, length(hex(b0_603))/2, length(hex(b0_604))/2, length(hex(b0_605))/2, length(hex(b0_606))/2, length(hex(b0_607))/2, length(hex(b0_608))/2, length(hex(b0_609))/2, length(hex(b0_610))/2, length(hex(b0_611))/2, length(hex(b0_612))/2, length(hex(b0_613))/2, length(hex(b0_614))/2, length(hex(b0_615))/2, length(hex(b0_616))/2, length(hex(b0_617))/2, length(hex(b0_618))/2, length(hex(b0_619))/2, length(hex(b0_620))/2, length(hex(b0_621))/2, length(hex(b0_622))/2, length(hex(b0_623))/2, length(hex(b0_624))/2, length(hex(b0_625))/2, length(hex(b0_626))/2, length(hex(b0_627))/2, length(hex(b0_628))/2, length(hex(b0_629))/2, length(hex(b0_630))/2, length(hex(b0_631))/2, length(hex(b0_632))/2, length(hex(b0_633))/2, length(hex(b0_634))/2, length(hex(b0_635))/2, length(hex(b0_636))/2, length(hex(b0_637))/2, length(hex(b0_638))/2, length(hex(b0_639))/2, length(hex(b0_640))/2, length(hex(b0_641))/2, length(hex(b0_642))/2, length(hex(b0_643))/2, length(hex(b0_644))/2, length(hex(b0_645))/2, length(hex(b0_646))/2, length(hex(b0_647))/2, length(hex(b0_648))/2, length(hex(b0_649))/2, length(hex(b0_650))/2, length(hex(b0_651))/2, length(hex(b0_652))/2, length(hex(b0_653))/2, length(hex(b0_654))/2, length(hex(b0_655))/2, length(hex(b0_656))/2, length(hex(b0_657))/2, length(hex(b0_658))/2, length(hex(b0_659))/2, length(hex(b0_660))/2, length(hex(b0_661))/2, length(hex(b0_662))/2, length(hex(b0_663))/2, length(hex(b0_664))/2, length(hex(b0_665))/2, length(hex(b0_666))/2, length(hex(b0_667))/2, length(hex(b0_668))/2, length(hex(b0_669))/2, length(hex(b0_670))/2, length(hex(b0_671))/2, length(hex(b0_672))/2, length(hex(b0_673))/2, length(hex(b0_674))/2, length(hex(b0_675))/2, length(hex(b0_676))/2, length(hex(b0_677))/2, length(hex(b0_678))/2, length(hex(b0_679))/2, length(hex(b0_680))/2, length(hex(b0_681))/2, length(hex(b0_682))/2, length(hex(b0_683))/2, length(hex(b0_684))/2, length(hex(b0_685))/2, length(hex(b0_686))/2, length(hex(b0_687))/2, length(hex(b0_688))/2, length(hex(b0_689))/2, length(hex(b0_690))/2, length(hex(b0_691))/2, length(hex(b0_692))/2, length(hex(b0_693))/2, length(hex(b0_694))/2, length(hex(b0_695))/2, length(hex(b0_696))/2, length(hex(b0_697))/2, length(hex(b0_698))/2, length(hex(b0_699))/2, length(hex(b0_700))/2, length(hex(b0_701))/2, length(hex(b0_702))/2, length(hex(b0_703))/2, length(hex(b0_704))/2, length(hex(b0_705))/2, length(hex(b0_706))/2, length(hex(b0_707))/2, length(hex(b0_708))/2, length(hex(b0_709))/2, length(hex(b0_710))/2, length(hex(b0_711))/2, length(hex(b0_712))/2, length(hex(b0_713))/2, length(hex(b0_714))/2, length(hex(b0_715))/2, length(hex(b0_716))/2, length(hex(b0_717))/2, length(hex(b0_718))/2, length(hex(b0_719))/2, length(hex(b0_720))/2, length(hex(b0_721))/2, length(hex(b0_722))/2, length(hex(b0_723))/2, length(hex(b0_724))/2, length(hex(b0_725))/2, length(hex(b0_726))/2, length(hex(b0_727))/2, length(hex(b0_728))/2, length(hex(b0_729))/2, length(hex(b0_730))/2, length(hex(b0_731))/2, length(hex(b0_732))/2, length(hex(b0_733))/2, length(hex(b0_734))/2, length(hex(b0_735))/2, length(hex(b0_736))/2, length(hex(b0_737))/2, length(hex(b0_738))/2, length(hex(b0_739))/2, length(hex(b0_740))/2, length(hex(b0_741))/2, length(hex(b0_742))/2, length(hex(b0_743))/2, length(hex(b0_744))/2, length(hex(b0_745))/2, length(hex(b0_746))/2, length(hex(b0_747))/2, length(hex(b0_748))/2, length(hex(b0_749))/2, length(hex(b0_750))/2, length(hex(b0_751))/2, length(hex(b0_752))/2, length(hex(b0_753))/2, length(hex(b0_754))/2, length(hex(b0_755))/2, length(hex(b0_756))/2, length(hex(b0_757))/2, length(hex(b0_758))/2, length(hex(b0_759))/2, length(hex(b0_760))/2, length(hex(b0_761))/2, length(hex(b0_762))/2, length(hex(b0_763))/2, length(hex(b0_764))/2, length(hex(b0_765))/2, length(hex(b0_766))/2, length(hex(b0_767))/2, length(hex(b0_768))/2, length(hex(b0_769))/2, length(hex(b0_770))/2, length(hex(b0_771))/2, length(hex(b0_772))/2, length(hex(b0_773))/2, length(hex(b0_774))/2, length(hex(b0_775))/2, length(hex(b0_776))/2, length(hex(b0_777))/2, length(hex(b0_778))/2, length(hex(b0_779))/2, length(hex(b0_780))/2, length(hex(b0_781))/2, length(hex(b0_782))/2, length(hex(b0_783))/2, length(hex(b0_784))/2, length(hex(b0_785))/2, length(hex(b0_786))/2, length(hex(b0_787))/2, length(hex(b0_788))/2, length(hex(b0_789))/2, length(hex(b0_790))/2, length(hex(b0_791))/2, length(hex(b0_792))/2, length(hex(b0_793))/2, length(hex(b0_794))/2, length(hex(b0_795))/2, length(hex(b0_796))/2, length(hex(b0_797))/2, length(hex(b0_798))/2, length(hex(b0_799))/2, length(hex(b0_800))/2, length(hex(b0_801))/2, length(hex(b0_802))/2, length(hex(b0_803))/2, length(hex(b0_804))/2, length(hex(b0_805))/2, length(hex(b0_806))/2, length(hex(b0_807))/2, length(hex(b0_808))/2, length(hex(b0_809))/2, length(hex(b0_810))/2, length(hex(b0_811))/2, length(hex(b0_812))/2, length(hex(b0_813))/2, length(hex(b0_814))/2, length(hex(b0_815))/2, length(hex(b0_816))/2, length(hex(b0_817))/2, length(hex(b0_818))/2, length(hex(b0_819))/2, length(hex(b0_820))/2, length(hex(b0_821))/2, length(hex(b0_822))/2, length(hex(b0_823))/2, length(hex(b0_824))/2, length(hex(b0_825))/2, length(hex(b0_826))/2, length(hex(b0_827))/2, length(hex(b0_828))/2, length(hex(b0_829))/2, length(hex(b0_830))/2, length(hex(b0_831))/2, length(hex(b0_832))/2, length(hex(b0_833))/2, length(hex(b0_834))/2, length(hex(b0_835))/2, length(hex(b0_836))/2, length(hex(b0_837))/2, length(hex(b0_838))/2, length(hex(b0_839))/2, length(hex(b0_840))/2, length(hex(b0_841))/2, length(hex(b0_842))/2, length(hex(b0_843))/2, length(hex(b0_844))/2, length(hex(b0_845))/2, length(hex(b0_846))/2, length(hex(b0_847))/2, length(hex(b0_848))/2, length(hex(b0_849))/2, length(hex(b0_850))/2, length(hex(b0_851))/2, length(hex(b0_852))/2, length(hex(b0_853))/2, length(hex(b0_854))/2, length(hex(b0_855))/2, length(hex(b0_856))/2, length(hex(b0_857))/2, length(hex(b0_858))/2, length(hex(b0_859))/2, length(hex(b0_860))/2, length(hex(b0_861))/2, length(hex(b0_862))/2, length(hex(b0_863))/2, length(hex(b0_864))/2, length(hex(b0_865))/2, length(hex(b0_866))/2, length(hex(b0_867))/2, length(hex(b0_868))/2, length(hex(b0_869))/2, length(hex(b0_870))/2, length(hex(b0_871))/2, length(hex(b0_872))/2, length(hex(b0_873))/2, length(hex(b0_874))/2, length(hex(b0_875))/2, length(hex(b0_876))/2, length(hex(b0_877))/2, length(hex(b0_878))/2, length(hex(b0_879))/2, length(hex(b0_880))/2, length(hex(b0_881))/2, length(hex(b0_882))/2, length(hex(b0_883))/2, length(hex(b0_884))/2, length(hex(b0_885))/2, length(hex(b0_886))/2, length(hex(b0_887))/2, length(hex(b0_888))/2, length(hex(b0_889))/2, length(hex(b0_890))/2, length(hex(b0_891))/2, length(hex(b0_892))/2, length(hex(b0_893))/2, length(hex(b0_894))/2, length(hex(b0_895))/2, length(hex(b0_896))/2, length(hex(b0_897))/2, length(hex(b0_898))/2, length(hex(b0_899))/2, length(hex(b0_900))/2, length(hex(b0_901))/2, length(hex(b0_902))/2, length(hex(b0_903))/2, length(hex(b0_904))/2, length(hex(b0_905))/2, length(hex(b0_906))/2, length(hex(b0_907))/2, length(hex(b0_908))/2, length(hex(b0_909))/2, length(hex(b0_910))/2, length(hex(b0_911))/2, length(hex(b0_912))/2, length(hex(b0_913))/2, length(hex(b0_914))/2, length(hex(b0_915))/2, length(hex(b0_916))/2, length(hex(b0_917))/2, length(hex(b0_918))/2, length(hex(b0_919))/2, length(hex(b0_920))/2, length(hex(b0_921))/2, length(hex(b0_922))/2, length(hex(b0_923))/2, length(hex(b0_924))/2, length(hex(b0_925))/2, length(hex(b0_926))/2, length(hex(b0_927))/2, length(hex(b0_928))/2, length(hex(b0_929))/2, length(hex(b0_930))/2, length(hex(b0_931))/2, length(hex(b0_932))/2, length(hex(b0_933))/2, length(hex(b0_934))/2, length(hex(b0_935))/2, length(hex(b0_936))/2, length(hex(b0_937))/2, length(hex(b0_938))/2, length(hex(b0_939))/2, length(hex(b0_940))/2, length(hex(b0_941))/2, length(hex(b0_942))/2, length(hex(b0_943))/2, length(hex(b0_944))/2, length(hex(b0_945))/2, length(hex(b0_946))/2, length(hex(b0_947))/2, length(hex(b0_948))/2, length(hex(b0_949))/2, length(hex(b0_950))/2, length(hex(b0_951))/2, length(hex(b0_952))/2, length(hex(b0_953))/2, length(hex(b0_954))/2, length(hex(b0_955))/2, length(hex(b0_956))/2, length(hex(b0_957))/2, length(hex(b0_958))/2, length(hex(b0_959))/2, length(hex(b0_960))/2, length(hex(b0_961))/2, length(hex(b0_962))/2, length(hex(b0_963))/2, length(hex(b0_964))/2, length(hex(b0_965))/2, length(hex(b0_966))/2, length(hex(b0_967))/2, length(hex(b0_968))/2, length(hex(b0_969))/2, length(hex(b0_970))/2, length(hex(b0_971))/2, length(hex(b0_972))/2, length(hex(b0_973))/2, length(hex(b0_974))/2, length(hex(b0_975))/2, length(hex(b0_976))/2, length(hex(b0_977))/2, length(hex(b0_978))/2, length(hex(b0_979))/2, length(hex(b0_980))/2, length(hex(b0_981))/2, length(hex(b0_982))/2, length(hex(b0_983))/2, length(hex(b0_984))/2, length(hex(b0_985))/2, length(hex(b0_986))/2, length(hex(b0_987))/2, length(hex(b0_988))/2, length(hex(b0_989))/2, length(hex(b0_990))/2, length(hex(b0_991))/2, length(hex(b0_992))/2, length(hex(b0_993))/2, length(hex(b0_994))/2, length(hex(b0_995))/2, length(hex(b0_996))/2, length(hex(b0_997))/2, length(hex(b0_998))/2]) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c1000_1000' FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.c1000_25x40 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b0_3, 'AggregateFunction(groupBitmap, UInt32)') AS b0_3, CAST(b0_4, 'AggregateFunction(groupBitmap, UInt32)') AS b0_4, CAST(b0_5, 'AggregateFunction(groupBitmap, UInt32)') AS b0_5, CAST(b0_6, 'AggregateFunction(groupBitmap, UInt32)') AS b0_6, CAST(b0_7, 'AggregateFunction(groupBitmap, UInt32)') AS b0_7, CAST(b0_8, 'AggregateFunction(groupBitmap, UInt32)') AS b0_8, CAST(b0_9, 'AggregateFunction(groupBitmap, UInt32)') AS b0_9, CAST(b0_10, 'AggregateFunction(groupBitmap, UInt32)') AS b0_10, CAST(b0_11, 'AggregateFunction(groupBitmap, UInt32)') AS b0_11, CAST(b0_12, 'AggregateFunction(groupBitmap, UInt32)') AS b0_12, CAST(b0_13, 'AggregateFunction(groupBitmap, UInt32)') AS b0_13, CAST(b0_14, 'AggregateFunction(groupBitmap, UInt32)') AS b0_14, CAST(b0_15, 'AggregateFunction(groupBitmap, UInt32)') AS b0_15, CAST(b0_16, 'AggregateFunction(groupBitmap, UInt32)') AS b0_16, CAST(b0_17, 'AggregateFunction(groupBitmap, UInt32)') AS b0_17, CAST(b0_18, 'AggregateFunction(groupBitmap, UInt32)') AS b0_18, CAST(b0_19, 'AggregateFunction(groupBitmap, UInt32)') AS b0_19, CAST(b0_20, 'AggregateFunction(groupBitmap, UInt32)') AS b0_20, CAST(b0_21, 'AggregateFunction(groupBitmap, UInt32)') AS b0_21, CAST(b0_22, 'AggregateFunction(groupBitmap, UInt32)') AS b0_22, CAST(b0_23, 'AggregateFunction(groupBitmap, UInt32)') AS b0_23, CAST(b1_0, 'AggregateFunction(groupBitmap, UInt32)') AS b1_0, CAST(b1_1, 'AggregateFunction(groupBitmap, UInt32)') AS b1_1, CAST(b1_2, 'AggregateFunction(groupBitmap, UInt32)') AS b1_2, CAST(b1_3, 'AggregateFunction(groupBitmap, UInt32)') AS b1_3, CAST(b1_4, 'AggregateFunction(groupBitmap, UInt32)') AS b1_4, CAST(b1_5, 'AggregateFunction(groupBitmap, UInt32)') AS b1_5, CAST(b1_6, 'AggregateFunction(groupBitmap, UInt32)') AS b1_6, CAST(b1_7, 'AggregateFunction(groupBitmap, UInt32)') AS b1_7, CAST(b1_8, 'AggregateFunction(groupBitmap, UInt32)') AS b1_8, CAST(b1_9, 'AggregateFunction(groupBitmap, UInt32)') AS b1_9, CAST(b1_10, 'AggregateFunction(groupBitmap, UInt32)') AS b1_10, CAST(b1_11, 'AggregateFunction(groupBitmap, UInt32)') AS b1_11, CAST(b1_12, 'AggregateFunction(groupBitmap, UInt32)') AS b1_12, CAST(b1_13, 'AggregateFunction(groupBitmap, UInt32)') AS b1_13, CAST(b1_14, 'AggregateFunction(groupBitmap, UInt32)') AS b1_14, CAST(b1_15, 'AggregateFunction(groupBitmap, UInt32)') AS b1_15, CAST(b1_16, 'AggregateFunction(groupBitmap, UInt32)') AS b1_16, CAST(b1_17, 'AggregateFunction(groupBitmap, UInt32)') AS b1_17, CAST(b1_18, 'AggregateFunction(groupBitmap, UInt32)') AS b1_18, CAST(b1_19, 'AggregateFunction(groupBitmap, UInt32)') AS b1_19, CAST(b1_20, 'AggregateFunction(groupBitmap, UInt32)') AS b1_20, CAST(b1_21, 'AggregateFunction(groupBitmap, UInt32)') AS b1_21, CAST(b1_22, 'AggregateFunction(groupBitmap, UInt32)') AS b1_22, CAST(b1_23, 'AggregateFunction(groupBitmap, UInt32)') AS b1_23, CAST(b1_24, 'AggregateFunction(groupBitmap, UInt32)') AS b1_24, CAST(b1_25, 'AggregateFunction(groupBitmap, UInt32)') AS b1_25, CAST(b1_26, 'AggregateFunction(groupBitmap, UInt32)') AS b1_26, CAST(b1_27, 'AggregateFunction(groupBitmap, UInt32)') AS b1_27, CAST(b1_28, 'AggregateFunction(groupBitmap, UInt32)') AS b1_28, CAST(b1_29, 'AggregateFunction(groupBitmap, UInt32)') AS b1_29, CAST(b1_30, 'AggregateFunction(groupBitmap, UInt32)') AS b1_30, CAST(b1_31, 'AggregateFunction(groupBitmap, UInt32)') AS b1_31, CAST(b1_32, 'AggregateFunction(groupBitmap, UInt32)') AS b1_32, CAST(b1_33, 'AggregateFunction(groupBitmap, UInt32)') AS b1_33, CAST(b1_34, 'AggregateFunction(groupBitmap, UInt32)') AS b1_34, CAST(b1_35, 'AggregateFunction(groupBitmap, UInt32)') AS b1_35, CAST(b1_36, 'AggregateFunction(groupBitmap, UInt32)') AS b1_36, CAST(b1_37, 'AggregateFunction(groupBitmap, UInt32)') AS b1_37, CAST(b1_38, 'AggregateFunction(groupBitmap, UInt32)') AS b1_38 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 3) AS b0_3, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 4) AS b0_4, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 5) AS b0_5, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 6) AS b0_6, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 7) AS b0_7, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 8) AS b0_8, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 9) AS b0_9, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 10) AS b0_10, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 11) AS b0_11, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 12) AS b0_12, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 13) AS b0_13, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 14) AS b0_14, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 15) AS b0_15, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 16) AS b0_16, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 17) AS b0_17, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 18) AS b0_18, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 19) AS b0_19, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 20) AS b0_20, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 21) AS b0_21, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 22) AS b0_22, groupBitmapIfState(row_id, (intDiv(value, 1) % 25) <= 23) AS b0_23, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 0) AS b1_0, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 1) AS b1_1, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 2) AS b1_2, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 3) AS b1_3, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 4) AS b1_4, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 5) AS b1_5, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 6) AS b1_6, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 7) AS b1_7, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 8) AS b1_8, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 9) AS b1_9, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 10) AS b1_10, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 11) AS b1_11, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 12) AS b1_12, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 13) AS b1_13, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 14) AS b1_14, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 15) AS b1_15, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 16) AS b1_16, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 17) AS b1_17, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 18) AS b1_18, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 19) AS b1_19, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 20) AS b1_20, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 21) AS b1_21, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 22) AS b1_22, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 23) AS b1_23, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 24) AS b1_24, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 25) AS b1_25, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 26) AS b1_26, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 27) AS b1_27, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 28) AS b1_28, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 29) AS b1_29, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 30) AS b1_30, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 31) AS b1_31, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 32) AS b1_32, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 33) AS b1_33, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 34) AS b1_34, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 35) AS b1_35, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 36) AS b1_36, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 37) AS b1_37, groupBitmapIfState(row_id, (intDiv(value, 25) % 40) <= 38) AS b1_38 FROM bitmapbench_4d0e7edb5a73.raw_1000);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b0_3))/2, length(hex(b0_4))/2, length(hex(b0_5))/2, length(hex(b0_6))/2, length(hex(b0_7))/2, length(hex(b0_8))/2, length(hex(b0_9))/2, length(hex(b0_10))/2, length(hex(b0_11))/2, length(hex(b0_12))/2, length(hex(b0_13))/2, length(hex(b0_14))/2, length(hex(b0_15))/2, length(hex(b0_16))/2, length(hex(b0_17))/2, length(hex(b0_18))/2, length(hex(b0_19))/2, length(hex(b0_20))/2, length(hex(b0_21))/2, length(hex(b0_22))/2, length(hex(b0_23))/2, length(hex(b1_0))/2, length(hex(b1_1))/2, length(hex(b1_2))/2, length(hex(b1_3))/2, length(hex(b1_4))/2, length(hex(b1_5))/2, length(hex(b1_6))/2, length(hex(b1_7))/2, length(hex(b1_8))/2, length(hex(b1_9))/2, length(hex(b1_10))/2, length(hex(b1_11))/2, length(hex(b1_12))/2, length(hex(b1_13))/2, length(hex(b1_14))/2, length(hex(b1_15))/2, length(hex(b1_16))/2, length(hex(b1_17))/2, length(hex(b1_18))/2, length(hex(b1_19))/2, length(hex(b1_20))/2, length(hex(b1_21))/2, length(hex(b1_22))/2, length(hex(b1_23))/2, length(hex(b1_24))/2, length(hex(b1_25))/2, length(hex(b1_26))/2, length(hex(b1_27))/2, length(hex(b1_28))/2, length(hex(b1_29))/2, length(hex(b1_30))/2, length(hex(b1_31))/2, length(hex(b1_32))/2, length(hex(b1_33))/2, length(hex(b1_34))/2, length(hex(b1_35))/2, length(hex(b1_36))/2, length(hex(b1_37))/2, length(hex(b1_38))/2]) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c1000_25x40' FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.c1000_10x10x10 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b0_3, 'AggregateFunction(groupBitmap, UInt32)') AS b0_3, CAST(b0_4, 'AggregateFunction(groupBitmap, UInt32)') AS b0_4, CAST(b0_5, 'AggregateFunction(groupBitmap, UInt32)') AS b0_5, CAST(b0_6, 'AggregateFunction(groupBitmap, UInt32)') AS b0_6, CAST(b0_7, 'AggregateFunction(groupBitmap, UInt32)') AS b0_7, CAST(b0_8, 'AggregateFunction(groupBitmap, UInt32)') AS b0_8, CAST(b1_0, 'AggregateFunction(groupBitmap, UInt32)') AS b1_0, CAST(b1_1, 'AggregateFunction(groupBitmap, UInt32)') AS b1_1, CAST(b1_2, 'AggregateFunction(groupBitmap, UInt32)') AS b1_2, CAST(b1_3, 'AggregateFunction(groupBitmap, UInt32)') AS b1_3, CAST(b1_4, 'AggregateFunction(groupBitmap, UInt32)') AS b1_4, CAST(b1_5, 'AggregateFunction(groupBitmap, UInt32)') AS b1_5, CAST(b1_6, 'AggregateFunction(groupBitmap, UInt32)') AS b1_6, CAST(b1_7, 'AggregateFunction(groupBitmap, UInt32)') AS b1_7, CAST(b1_8, 'AggregateFunction(groupBitmap, UInt32)') AS b1_8, CAST(b2_0, 'AggregateFunction(groupBitmap, UInt32)') AS b2_0, CAST(b2_1, 'AggregateFunction(groupBitmap, UInt32)') AS b2_1, CAST(b2_2, 'AggregateFunction(groupBitmap, UInt32)') AS b2_2, CAST(b2_3, 'AggregateFunction(groupBitmap, UInt32)') AS b2_3, CAST(b2_4, 'AggregateFunction(groupBitmap, UInt32)') AS b2_4, CAST(b2_5, 'AggregateFunction(groupBitmap, UInt32)') AS b2_5, CAST(b2_6, 'AggregateFunction(groupBitmap, UInt32)') AS b2_6, CAST(b2_7, 'AggregateFunction(groupBitmap, UInt32)') AS b2_7, CAST(b2_8, 'AggregateFunction(groupBitmap, UInt32)') AS b2_8 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 3) AS b0_3, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 4) AS b0_4, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 5) AS b0_5, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 6) AS b0_6, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 7) AS b0_7, groupBitmapIfState(row_id, (intDiv(value, 1) % 10) <= 8) AS b0_8, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 0) AS b1_0, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 1) AS b1_1, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 2) AS b1_2, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 3) AS b1_3, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 4) AS b1_4, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 5) AS b1_5, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 6) AS b1_6, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 7) AS b1_7, groupBitmapIfState(row_id, (intDiv(value, 10) % 10) <= 8) AS b1_8, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 0) AS b2_0, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 1) AS b2_1, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 2) AS b2_2, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 3) AS b2_3, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 4) AS b2_4, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 5) AS b2_5, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 6) AS b2_6, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 7) AS b2_7, groupBitmapIfState(row_id, (intDiv(value, 100) % 10) <= 8) AS b2_8 FROM bitmapbench_4d0e7edb5a73.raw_1000);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b0_3))/2, length(hex(b0_4))/2, length(hex(b0_5))/2, length(hex(b0_6))/2, length(hex(b0_7))/2, length(hex(b0_8))/2, length(hex(b1_0))/2, length(hex(b1_1))/2, length(hex(b1_2))/2, length(hex(b1_3))/2, length(hex(b1_4))/2, length(hex(b1_5))/2, length(hex(b1_6))/2, length(hex(b1_7))/2, length(hex(b1_8))/2, length(hex(b2_0))/2, length(hex(b2_1))/2, length(hex(b2_2))/2, length(hex(b2_3))/2, length(hex(b2_4))/2, length(hex(b2_5))/2, length(hex(b2_6))/2, length(hex(b2_7))/2, length(hex(b2_8))/2]) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c1000_10x10x10' FORMAT TabSeparatedRaw;

CREATE TABLE bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 ENGINE=MergeTree ORDER BY tuple() AS SELECT CAST(universe, 'AggregateFunction(groupBitmap, UInt32)') AS universe, CAST(b0_0, 'AggregateFunction(groupBitmap, UInt32)') AS b0_0, CAST(b0_1, 'AggregateFunction(groupBitmap, UInt32)') AS b0_1, CAST(b0_2, 'AggregateFunction(groupBitmap, UInt32)') AS b0_2, CAST(b0_3, 'AggregateFunction(groupBitmap, UInt32)') AS b0_3, CAST(b1_0, 'AggregateFunction(groupBitmap, UInt32)') AS b1_0, CAST(b1_1, 'AggregateFunction(groupBitmap, UInt32)') AS b1_1, CAST(b1_2, 'AggregateFunction(groupBitmap, UInt32)') AS b1_2, CAST(b1_3, 'AggregateFunction(groupBitmap, UInt32)') AS b1_3, CAST(b2_0, 'AggregateFunction(groupBitmap, UInt32)') AS b2_0, CAST(b2_1, 'AggregateFunction(groupBitmap, UInt32)') AS b2_1, CAST(b2_2, 'AggregateFunction(groupBitmap, UInt32)') AS b2_2, CAST(b2_3, 'AggregateFunction(groupBitmap, UInt32)') AS b2_3, CAST(b3_0, 'AggregateFunction(groupBitmap, UInt32)') AS b3_0, CAST(b3_1, 'AggregateFunction(groupBitmap, UInt32)') AS b3_1, CAST(b3_2, 'AggregateFunction(groupBitmap, UInt32)') AS b3_2, CAST(b3_3, 'AggregateFunction(groupBitmap, UInt32)') AS b3_3, CAST(b3_4, 'AggregateFunction(groupBitmap, UInt32)') AS b3_4, CAST(b3_5, 'AggregateFunction(groupBitmap, UInt32)') AS b3_5, CAST(b3_6, 'AggregateFunction(groupBitmap, UInt32)') AS b3_6 FROM (SELECT groupBitmapState(row_id) AS universe, groupBitmapIfState(row_id, (intDiv(value, 1) % 5) <= 0) AS b0_0, groupBitmapIfState(row_id, (intDiv(value, 1) % 5) <= 1) AS b0_1, groupBitmapIfState(row_id, (intDiv(value, 1) % 5) <= 2) AS b0_2, groupBitmapIfState(row_id, (intDiv(value, 1) % 5) <= 3) AS b0_3, groupBitmapIfState(row_id, (intDiv(value, 5) % 5) <= 0) AS b1_0, groupBitmapIfState(row_id, (intDiv(value, 5) % 5) <= 1) AS b1_1, groupBitmapIfState(row_id, (intDiv(value, 5) % 5) <= 2) AS b1_2, groupBitmapIfState(row_id, (intDiv(value, 5) % 5) <= 3) AS b1_3, groupBitmapIfState(row_id, (intDiv(value, 25) % 5) <= 0) AS b2_0, groupBitmapIfState(row_id, (intDiv(value, 25) % 5) <= 1) AS b2_1, groupBitmapIfState(row_id, (intDiv(value, 25) % 5) <= 2) AS b2_2, groupBitmapIfState(row_id, (intDiv(value, 25) % 5) <= 3) AS b2_3, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 0) AS b3_0, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 1) AS b3_1, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 2) AS b3_2, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 3) AS b3_3, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 4) AS b3_4, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 5) AS b3_5, groupBitmapIfState(row_id, (intDiv(value, 125) % 8) <= 6) AS b3_6 FROM bitmapbench_4d0e7edb5a73.raw_1000);

SELECT arraySum([length(hex(b0_0))/2, length(hex(b0_1))/2, length(hex(b0_2))/2, length(hex(b0_3))/2, length(hex(b1_0))/2, length(hex(b1_1))/2, length(hex(b1_2))/2, length(hex(b1_3))/2, length(hex(b2_0))/2, length(hex(b2_1))/2, length(hex(b2_2))/2, length(hex(b2_3))/2, length(hex(b3_0))/2, length(hex(b3_1))/2, length(hex(b3_2))/2, length(hex(b3_3))/2, length(hex(b3_4))/2, length(hex(b3_5))/2, length(hex(b3_6))/2]) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT length(hex(universe))/2 FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) FROM system.parts WHERE active AND database='bitmapbench_4d0e7edb5a73' AND table='c1000_5x5x5x8' FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 998 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_4, bitmapAnd(b1_5, b0_20)), bitmapOr(b1_3, bitmapAnd(b1_4, b0_1)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_9, bitmapAnd(b1_10, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, b0_1))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_563, b0_268)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 952 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 333 AND 333 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_19)), bitmapOr(b1_4, bitmapAnd(b1_5, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, b0_0)))), bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_644, b0_149)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_1, bitmapAnd(b1_2, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_15, bitmapAnd(b1_16, b0_21)), bitmapOr(b1_6, bitmapAnd(b1_7, b0_11)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 150 AND 644 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapOr(b1_5, bitmapAnd(b1_6, b0_3)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_5, bitmapAnd(b1_6, b0_8)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 20 AND 627 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_3))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 250 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_38, b0_23)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_998)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_200, b0_99)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 102 AND 145 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_750) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_3, bitmapAnd(b3_4, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 999 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_3)))), bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_2, bitmapAnd(b1_3, b0_2)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(universe) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_421, b0_186)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapAnd(b1_0, b0_0))), bitmapAnd(b2_0, bitmapOr(b1_8, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 187 AND 421 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_7, bitmapAnd(b1_8, b0_0)), bitmapOr(b1_2, bitmapAnd(b1_3, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 269 AND 563 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_333, b0_332)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_1)))))), bitmapOr(b3_2, bitmapAnd(b3_3, bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_500) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_8, bitmapOr(b1_4, bitmapAnd(b1_5, b0_2))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 500 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 250 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 100 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 998 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_998) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b3_6, bitmapOr(b2_3, bitmapOr(b1_3, b0_2))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_37, bitmapAnd(b1_38, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 0 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_750, b0_249)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_1, bitmapAnd(b1_2, b0_1)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_7, bitmapAnd(b1_8, b0_6)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, b0_5)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapAnd(b1_0, b0_1))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_17, bitmapAnd(b1_18, b0_6)), bitmapOr(b1_15, bitmapAnd(b1_16, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_29, bitmapAnd(b1_30, b0_0)), bitmapOr(b1_8, bitmapAnd(b1_9, universe)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 750 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_145, b0_101)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 0 AND 999 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_8, bitmapOr(b1_8, b0_8))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_627, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_952, b0_19)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_0) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_5, bitmapAnd(b3_6, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_250) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_3, bitmapAnd(b1_4, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_12, bitmapAnd(b1_13, b0_8)), bitmapOr(b1_12, bitmapAnd(b1_13, b0_7)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_4, bitmapAnd(b3_5, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe))))), bitmapOr(b3_0, bitmapAnd(b3_1, bitmapAnd(b2_0, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_23))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b1_19, bitmapAnd(b1_20, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_1, bitmapAnd(b1_2, b0_7)))), bitmapAnd(b2_0, bitmapOr(b1_0, bitmapAnd(b1_1, universe))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_0, bitmapAnd(b3_1, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_0))))), bitmapAnd(b3_0, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapOr(b2_4, bitmapAnd(b2_5, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b1_38, b0_22))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 409 AND 456 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, bitmapOr(b2_8, bitmapOr(b1_8, b0_8)))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(b0_100) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(b0_456, b0_408)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_6, bitmapAnd(b2_7, bitmapOr(b1_4, bitmapAnd(b1_5, b0_0)))), bitmapOr(b2_1, bitmapAnd(b2_2, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_21, bitmapAnd(b1_22, b0_13)), bitmapOr(b1_9, bitmapAnd(b1_10, b0_18)))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_3, bitmapAnd(b2_4, bitmapOr(b1_4, bitmapAnd(b1_5, b0_6)))), bitmapOr(b2_3, bitmapAnd(b2_4, bitmapAnd(b1_0, b0_8))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b1_24, bitmapAnd(b1_25, b0_2)), bitmapAnd(b1_0, b0_19))) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(universe, b0_997)) FROM bitmapbench_4d0e7edb5a73.c1000_1000 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_6, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapAnd(b1_0, b0_2)))), bitmapAnd(b3_0, bitmapAnd(b2_0, bitmapOr(b1_2, bitmapAnd(b1_3, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value BETWEEN 100 AND 200 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b1_0, b0_0)) FROM bitmapbench_4d0e7edb5a73.c1000_25x40 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b2_5, bitmapAnd(b2_6, bitmapOr(b1_3, bitmapAnd(b1_4, b0_4)))), bitmapOr(b2_0, bitmapAnd(b2_1, bitmapOr(b1_3, bitmapAnd(b1_4, universe)))))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b2_0, bitmapAnd(b1_0, b0_0))) FROM bitmapbench_4d0e7edb5a73.c1000_10x10x10 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAndnot(bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_3)))))), bitmapOr(b3_1, bitmapAnd(b3_2, bitmapOr(b2_2, bitmapAnd(b2_3, bitmapOr(b1_0, bitmapAnd(b1_1, b0_2)))))))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

SELECT bitmapCardinality(bitmapAnd(b3_0, bitmapOr(b2_3, bitmapAnd(b1_0, b0_0)))) FROM bitmapbench_4d0e7edb5a73.c1000_5x5x5x8 FORMAT TabSeparatedRaw;

EXPLAIN PLAN SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_100 WHERE value <= 50 FORMAT TabSeparatedRaw;

EXPLAIN PLAN SELECT count() FROM bitmapbench_4d0e7edb5a73.raw_1000 WHERE value <= 500 FORMAT TabSeparatedRaw;
