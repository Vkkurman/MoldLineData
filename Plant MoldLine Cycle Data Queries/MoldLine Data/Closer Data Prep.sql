WITH CCLAggregatedData AS (
    SELECT
    ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    MAX("DataValue") FILTER (WHERE "TestID" = 1) AS 	"Pawls Sel (1 East 2 West 3 Both)",
	MAX("DataValue") FILTER (WHERE "TestID" = 50) AS 	"Mold Car Number",
	MAX("DataValue") FILTER (WHERE "TestID" = 51) AS 	"Mold Car Data Valid",
	MAX("DataValue") FILTER (WHERE "TestID" = 52) AS 	"Drag Flask #",
	MAX("DataValue") FILTER (WHERE "TestID" = 53) AS 	"Drag Flask Data valid",
	MAX("DataValue") FILTER (WHERE "TestID" = 400) AS 	"Maximum calculated mold line speed",
	MAX("DataValue") FILTER (WHERE "TestID" = 533) AS 	"Pattern ID",
	MAX("DataValue") FILTER (WHERE "TestID" = 550) AS 	"Inst. Flow",
	MAX("DataValue") FILTER (WHERE "TestID" = 551) AS 	"Air Pressure",
	MAX("DataValue") FILTER (WHERE "TestID" = 552) AS 	"Total Flow",
	MAX("DataValue") FILTER (WHERE "TestID" = 553) AS 	"Air Temperature",
	MAX("DataValue") FILTER (WHERE "TestID" = 554) AS 	"Dew Point",
	MAX("DataValue") FILTER (WHERE "TestID" = 555) AS 	"Humidity"
    FROM public."Amass_ProcessVariable_CS_Master_36HR"
    WHERE 
    "ProcessID" = 3
    AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
    GROUP BY "ProcessPLCLastDateTime"
),
CCLRolloverDetection AS (
    SELECT *,
        LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
    FROM CCLAggregatedData
),
CCLCycleFlag AS (
    SELECT *,
        CASE 
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
            ELSE 0 
        END AS "CCL_Is_New_Cycle"
    FROM CCLRolloverDetection
)

--join section
SELECT 
	("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    "Mold Car Number",
	SUM("CCL_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "CCL_Cycle_Counter",
	"Pawls Sel (1 East 2 West 3 Both)",
	"Mold Car Data Valid",
	"Drag Flask #",
	"Drag Flask Data valid",
	"Maximum calculated mold line speed",
	"Pattern ID",
	"Inst. Flow",
	"Air Pressure",
	"Total Flow",
	"Air Temperature",
	"Dew Point",
	"Humidity"
	--INTO public."pm_CopeCloser"
FROM CCLCycleFlag
ORDER BY "ProcessPLCLastDateTime";