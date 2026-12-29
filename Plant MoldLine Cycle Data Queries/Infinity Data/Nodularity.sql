
--SPO
SELECT
	    "F_SGTM_DateTime_DST_ADJ",
		"PART_GRP_F_NAME" as "Part Group",
	    MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat #') AS "Heat #",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat # Check') AS "Heat # Check",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Mold Number') AS "Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Molds') AS "Molds",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Number of Molds') AS "Number of Molds",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Previous Heat #') AS "Previous Heat #",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Previous Mold Number') AS "Previous Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='% qpon Nodularity') AS "% qpon Nodularity"
	FROM public."INF-Infinity"
	WHERE  ("F_SGTM_DateTime_DST_ADJ" - INTERVAL '3 hours')::date = '2026-11-12'
    AND "PRCS_GRP_F_NAME" = 'Metal Lab'
	GROUP BY "F_SGTM_DateTime_DST_ADJ", "PART_GRP_F_NAME"
	ORDER BY "F_SGTM_DateTime_DST_ADJ" desc




--ALINE
SELECT
	    "F_SGTM_DateTime_DST_ADJ",
		"PART_GRP_F_NAME" as "Part Group",
	    MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Aline Mold Number') AS "Aline Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Aline Number of Molds') AS "Aline Number of Molds",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Aline Previous Mold Number') AS "Aline Previous Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat # Check') AS "Heat # Check",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat No.') AS "Heat No.",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Previous Heat #') AS "Previous Heat #",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Previous Mold Number') AS "Previous Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='% qpon Nodularity') AS "% qpon Nodularity"
	FROM public."INF-Infinity"
	WHERE  ("F_SGTM_DateTime_DST_ADJ" - INTERVAL '3 hours')::date = '2026-11-12'
    AND "PRCS_GRP_F_NAME" = 'Metal Lab'
	GROUP BY "F_SGTM_DateTime_DST_ADJ", "PART_GRP_F_NAME"
	ORDER BY "F_SGTM_DateTime_DST_ADJ" desc
