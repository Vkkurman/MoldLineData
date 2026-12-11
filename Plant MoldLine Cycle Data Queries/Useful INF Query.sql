--SELECT Distinct "TEST_DAT_F_NAME"
--
--  FROM public."INF-Infinity"
--  where 
--("F_SGTM_DateTime_DST_ADJ" > NOW() - INTERVAL '14 Days')
--AND "PRCS_GRP_F_NAME" = '(SPO Pouring'
--AND "TEST_GRP_F_NAME" = 'iron chemistry'
--
--ORDER BY "F_SGTM_DateTime_DST_ADJ" desc, "TEST_DAT_F_NAME"

-- Metal lab/ Nodularity

SELECT
	    "F_SGTM_DateTime_DST_ADJ",
	    MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Aline Mold Number') AS "Aline Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Aline Number of Molds') AS "Aline Number of Molds",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Aline Previous Mold Number') AS "Aline Previous Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat #') AS "Heat #",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat # Check') AS "Heat # Check",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Heat No.') AS "Heat No.",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Mold Number') AS "Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Molds') AS "Molds",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Number of Molds') AS "Number of Molds",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Previous Heat #') AS "Previous Heat #",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='Previous Mold Number') AS "Previous Mold Number",
		MAX("F_VAL") FILTER (WHERE "TEST_DAT_F_NAME" ='% qpon Nodularity') AS "% qpon Nodularity"
	FROM public."INF-Infinity"
	WHERE  ("F_SGTM_DateTime_DST_ADJ" > NOW() - INTERVAL '14 Days')
    AND "PRCS_GRP_F_NAME" = 'Metal Lab'
	GROUP BY "F_SGTM_DateTime_DST_ADJ"
	ORDER BY "F_SGTM_DateTime_DST_ADJ" desc



--SPO Pouring Chemistry
SELECT
	    "F_SGTM_DateTime_DST_ADJ",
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
	WHERE  ("F_SGTM_DateTime_DST_ADJ" > NOW() - INTERVAL '14 Days')
    AND "PRCS_GRP_F_NAME" = '(SPO Pouring'
	AND "TEST_GRP_F_NAME" = 'iron chemistry'
	GROUP BY "F_SGTM_DateTime_DST_ADJ"
	ORDER BY "F_SGTM_DateTime_DST_ADJ" desc