WITH CB2AggregatedData AS (
    SELECT
    ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    --MAX("DataValue") FILTER (WHERE "TestID" = TID) AS "TIDesc",
    --rest of columns
    FROM public."Amass_ProcessVariable_CS_Master"
    WHERE 
    "ProcessID" = 101
    AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
    GROUP BY "ProcessPLCLastDateTime"
),
CB2RolloverDetection AS (
    SELECT *,
        LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
    FROM CB2AggregatedData
),
CB2CycleFlag AS (
    SELECT *,
        CASE 
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
            ELSE 0 
        END AS "CB2_Is_New_Cycle"
    FROM CB2RolloverDetection
)

--join section
SELECT 
	("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    "Mold Car Number",
	SUM("CB2_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "CB2_Cycle_Counter",
	--rest of columns
FROM CB2CycleFlag

ORDER BY "ProcessPLCLastDateTime";