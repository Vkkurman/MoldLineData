

Select Distinct "TestID", "TestIDDesc"
 FROM public."Amass_ProcessVariable_CS_Master"
	WHERE "ProcessID" = 55 AND  "ProcessPLCLastDateTime" > NOW() - INTERVAL '1 day'
	GROUP BY "ProcessPLCLastDateTime"




--MAX("DataValue") FILTER (WHERE "TestID" = 50) AS "Mold Car Number",


