	--SELECT  "ProcessID", "ProcessIDDesc", "ProcessPLCLastDateTime",  "TypeOfCycleStart", "TypeOfCycle", "TypeOfCycleEnd", "PartID", "PartIDDesc", "LotID", "TestID", "TestIDDesc", "DataValue", "LCL", "LSL", "SP", "UCL", "USL",  "LCL_211", "LSL_211", "SP_211", "UCL_211", "USL_211" 
	--FROM public."Amass_ProcessVariable_CS_Master"
	--WHERE "ProcessID" = 1 AND "ProcessPLCLastDateTime" > NOW()- INTERVAL '5 Days'
	--Order by "ProcessPLCLastDateTime" desc, "TestID" asc;


	SELECT
	("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",

    
    MAX("DataValue") FILTER (WHERE "TestID" = 11)  AS "Mold car number at Sand adder",
    MAX("DataValue") FILTER (WHERE "TestID" = 12)  AS "Mold ID at Sand Adder",
    MAX("DataValue") FILTER (WHERE "TestID" = 83)  AS "Moldcar at Separator profile",	
    MAX("DataValue") FILTER (WHERE "TestID" = 80)  AS "Difference from mold and spue height",
    MAX("DataValue") FILTER (WHERE "TestID" = 81)  AS "Sprue cup highest measurement",
    MAX("DataValue") FILTER (WHERE "TestID" = 82)  AS "Sprue cup Average measurement",
    MAX("DataValue") FILTER (WHERE "TestID" = 84)  AS "Short Pour removed by panelview",
    MAX("DataValue") FILTER (WHERE "TestID" = 104) AS "Processor Low Battery",
    MAX("DataValue") FILTER (WHERE "TestID" = 150) AS "MoldLine Speed",
    MAX("DataValue") FILTER (WHERE "TestID" = 200) AS "Auto Speed Setpoint",
    MAX("DataValue") FILTER (WHERE "TestID" = 298) AS "Moldcar number at the North Missing Wheel",
    MAX("DataValue") FILTER (WHERE "TestID" = 299) AS "Moldcar number at the South Missing Wheel",
    MAX("DataValue") FILTER (WHERE "TestID" = 300) AS "North East Wheel missing",
    MAX("DataValue") FILTER (WHERE "TestID" = 301) AS "North West missing wheel",
    MAX("DataValue") FILTER (WHERE "TestID" = 302) AS "South East missing wheel",
    MAX("DataValue") FILTER (WHERE "TestID" = 303) AS "South West missing wheel",
    MAX("DataValue") FILTER (WHERE "TestID" = 305) AS "New Missing Wheel North",
    MAX("DataValue") FILTER (WHERE "TestID" = 306) AS "New Missing Wheel South",
    MAX("DataValue") FILTER (WHERE "TestID" = 307) AS "South West Wheel Temperature",
    MAX("DataValue") FILTER (WHERE "TestID" = 308) AS "South East Wheel Temperature",
    MAX("DataValue") FILTER (WHERE "TestID" = 309) AS "North West Wheel Temperature",
    MAX("DataValue") FILTER (WHERE "TestID" = 310) AS "North East Wheel Temperature",
	MAX("DataValue") FILTER (WHERE "TestID" = 10)  AS "Sand added"

FROM public."Amass_ProcessVariable_CS_Master"
WHERE 
"ProcessID" = 1
AND "ProcessPLCLastDateTime" > NOW()- INTERVAL '8 Days'
AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'

GROUP BY "ProcessPLCLastDateTime"

ORDER BY "ProcessPLCLastDateTime";