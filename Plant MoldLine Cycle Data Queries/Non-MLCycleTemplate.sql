
WITH RECURSIVE
XXXBaseData AS (
    SELECT
		("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
	    "ProcessPLCLastDateTime"
        --columns
	    --MAX("DataValue") FILTER (WHERE "TestID" = 1)   AS "Pattern ID",
	    
	FROM public."Amass_ProcessVariable_CS_Master"
	WHERE "ProcessID" = 4 AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
	GROUP BY "ProcessPLCLastDateTime"
),
XXXOrderedData AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY "ProcessPLCLastDateTime"
        ) AS rn
    FROM XXXBaseData
),

XXXAdjustedData AS (

    -- First record
    SELECT
        *,
        rn
    FROM XXXOrderedData
    WHERE rn = 1
    UNION ALL
    -- Subsequent records
    SELECT
        n.rn,
        n."ProcessPLCLastDateTime",
        n."Mold Car Number",
        calc."AdjMoldCar",
		--n.columns
    FROM XXXAdjustedData a
    INNER JOIN XXXOrderedData n
        ON n.rn = a.rn + 1
    CROSS JOIN LATERAL (
        SELECT 
            CASE
                WHEN n."Mold Car Number" = 1 AND a."AdjMoldCar" % 467 <> 0 THEN (a."AdjMoldCar" % 467) + 1
                WHEN (n."Mold Car Number" - a."AdjMoldCar" + 467) % 467 = 0 OR (n."Mold Car Number" - a."AdjMoldCar" + 467) % 467 > 465 THEN (a."AdjMoldCar" % 467) + 1
                ELSE n."Mold Car Number"
            END AS "AdjMoldCar"
    ) calc
),


XXXRolloverDetection AS (
    SELECT *,
        LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
    FROM XXXAdjusteddata
),
XXXCycleFlag AS (
    SELECT *,
        CASE 
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
            ELSE 0 
        END AS "XXX_Is_New_Cycle"
    FROM XXXRolloverDetection
)


Select  
        "ProcessPLCLastDateTime",
        "Mold Car Number",
		SUM("XXX_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "XXX_Cycle_Counter",
        --Columns
		FROM XXXCycleFlag
    	Order by "ProcessPLCLastDateTime"