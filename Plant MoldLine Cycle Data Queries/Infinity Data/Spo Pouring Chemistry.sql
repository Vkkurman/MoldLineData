
--SPO Pouring Chemistry
SELECT
	    "F_SGTM_DateTime_DST_ADJ",
		"PART_GRP_F_NAME" as "Part Group",
	    MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='AF(Ni)') AS "AF(Ni)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Al)') AS "(%Al)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(Alloy Factor)') AS "(Alloy Factor)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%As)') AS "(%As)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%B)') AS "(%B)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Ce)') AS "(%Ce)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(CE)') AS "(CE)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%C from spec)') AS "(%C from spec)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%C leco)') AS "(%C leco)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Co)') AS "(%Co)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Cr)') AS "(%Cr)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Cu)') AS "(%Cu)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Cu Equivalent') AS "Cu Equivalent",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Forward Seg. Elements') AS "Forward Seg. Elements",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%La)') AS "(%La)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Mg)') AS "(%Mg)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Mn)') AS "(%Mn)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Mo)') AS "(%Mo)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Nb)') AS "(%Nb)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Ni)') AS "(%Ni)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%P)') AS "(%P)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Pb)') AS "(%Pb)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Sb)') AS "(%Sb)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%S from spec)') AS "(%S from spec)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Si)') AS "(%Si)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%S leco)') AS "(%S leco)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Sn)') AS "(%Sn)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Te)') AS "(%Te)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Ti)') AS "(%Ti)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='TRE') AS "TRE",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%V)') AS "(%V)",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='(%Zn)') AS "(%Zn)"
	FROM public."INF-Infinity"
	WHERE  ("F_SGTM_DateTime_DST_ADJ" - INTERVAL '3 hours')::date = '2026-11-12'
    AND "PRCS_GRP_F_NAME" = '(SPO Pouring'
	AND "TEST_GRP_F_NAME" = 'iron chemistry'
	GROUP BY "F_SGTM_DateTime_DST_ADJ", "PART_GRP_F_NAME"
	ORDER BY "F_SGTM_DateTime_DST_ADJ" desc
