WITH CCLAggregatedData AS (
    SELECT
    ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    MAX("DataValue") FILTER (WHERE "TestID" = 1) AS 	"Pattern ID",
	MAX("DataValue") FILTER (WHERE "TestID" = 2) AS 	"Slow Closer mode enable",
	MAX("DataValue") FILTER (WHERE "TestID" = 3) AS 	"Roller Bar Extended in Degrees",
	MAX("DataValue") FILTER (WHERE "TestID" = 4) AS 	"Roller Bars Retracted in Degrees",
	MAX("DataValue") FILTER (WHERE "TestID" = 50) AS 	"Mold Car Number",
	MAX("DataValue") FILTER (WHERE "TestID" = 398) AS 	"South Cope On Drag Distance",
	MAX("DataValue") FILTER (WHERE "TestID" = 399) AS 	"North Cope On Drag Distance",
	MAX("DataValue") FILTER (WHERE "TestID" = 400) AS 	"Maximum calculated mold line speed",
	MAX("DataValue") FILTER (WHERE "TestID" = 401) AS 	"Waiting for Moldline",
	MAX("DataValue") FILTER (WHERE "TestID" = 404) AS 	"Waiting for a mold"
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
	"Pattern ID",
	"Slow Closer mode enable",
	"Roller Bar Extended in Degrees",
	"Roller Bars Retracted in Degrees",
	"South Cope On Drag Distance",
	"North Cope On Drag Distance",
	"Maximum calculated mold line speed",
	"Waiting for Moldline",
	"Waiting for a mold"
	--INTO public."pm_CopeCloser"
FROM CCLCycleFlag
ORDER BY "ProcessPLCLastDateTime";