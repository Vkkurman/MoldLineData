

Select Distinct "TestID", "TestIDDesc"
FROM FROM public."Amass_ProcessVariable_CS_Master"
	WHERE "ProcessID" = X AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
	GROUP BY "ProcessPLCLastDateTime"




--MAX("DataValue") FILTER (WHERE "TestID" = 50) AS "Mold Car Number",
