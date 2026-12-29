Select 
	("ProcessPLCLastDateTime" - INTERVAL '3 hours')::DATE AS "SpoDay",
	"ProcessPLCLastDateTime",
    MAX("DataValue") FILTER (WHERE "TestID" = 1) AS "Ladle Weight",
    MAX("DataValue") FILTER (WHERE "TestID" = 2) AS "Mag Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 3) AS "Silicon Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 4) AS "Cover Steel Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 5) AS "Nodulant Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 6) AS "Moly Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 7) AS "Copper Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 8) AS "Chills Comp. SP",
    MAX("DataValue") FILTER (WHERE "TestID" = 9) AS "Carbon Comp. SP",
    MAX("DataValue") FILTER (WHERE "TestID" = 10) AS "Asea in use",
    MAX("DataValue") FILTER (WHERE "TestID" = 11) AS "MIP job ID",
    MAX("DataValue") FILTER (WHERE "TestID" = 12) AS "Splashings Comp. SP",
    MAX("DataValue") FILTER (WHERE "TestID" = 13) AS "Manganese Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 18) AS "Ladle Fill Time",
    MAX("DataValue") FILTER (WHERE "TestID" = 19) AS "Ladle Color",
    MAX("DataValue") FILTER (WHERE "TestID" = 24) AS "Splashings Addition",
    MAX("DataValue") FILTER (WHERE "TestID" = 28) AS "Scale Calibrated",
    MAX("DataValue") FILTER (WHERE "TestID" = 29) AS "Last_Asea_Spout_Temp",
    MAX("DataValue") FILTER (WHERE "TestID" = 30) AS "Rock Test Failed",
    MAX("DataValue") FILTER (WHERE "TestID" = 31) AS "Rock Forward Time",
    MAX("DataValue") FILTER (WHERE "TestID" = 32) AS "Rock Back Time",
    MAX("DataValue") FILTER (WHERE "TestID" = 33) AS "Rock 1 Status",
    MAX("DataValue") FILTER (WHERE "TestID" = 34) AS "Rock 2 Status",
    MAX("DataValue") FILTER (WHERE "TestID" = 35) AS "Rock Test Completed",
	ROW_NUMBER() OVER (ORDER BY "ProcessPLCLastDateTime") AS "LadleID"
	--INTO public."pm_SpoLadleAddition"
	FROM public."Amass_ProcessVariable_CS_Master_36HR" 
	WHERE "ProcessID" = 40 
	AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
	GROUP BY "ProcessPLCLastDateTime"



SELECT "SpoDay",
 "ProcessPLCLastDateTime",
 "Ladle Weight",
 "Mag Addition",
 "Silicon Addition",
 "Cover Steel Addition",
 "Nodulant Addition",
 "Moly Addition",
 "Copper Addition",
 "Chills Comp. SP",
 "Carbon Comp. SP",
 "Asea in use",
 "MIP job ID",
 "Splashings Comp. SP",
 "Manganese Addition",
 "Ladle Fill Time",
 "Ladle Color",
 "Splashings Addition",
 "Scale Calibrated",
 "Last_Asea_Spout_Temp",
 "Rock Test Failed",
 "Rock Forward Time",
 "Rock Back Time",
 "Rock 1 Status",
 "Rock 2 Status",
 "Rock Test Completed",
 "LadleID"
	FROM public."pm_SpoLadleAddition";