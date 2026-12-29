
WITH RECURSIVE
CMMBaseData AS (
    SELECT
		("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
	    "ProcessPLCLastDateTime",
        MAX("DataValue") FILTER (WHERE "TestID" = 1 ) AS  "Pattern ID",
        MAX("DataValue") FILTER (WHERE "TestID" = 2 ) AS  "Squeeze pressure",
        MAX("DataValue") FILTER (WHERE "TestID" = 3 ) AS  "Head position at pressure",
        MAX("DataValue") FILTER (WHERE "TestID" = 6 ) AS  "Stop Rapp by (1 time 2 head position 3 pressure)",
        MAX("DataValue") FILTER (WHERE "TestID" = 8 ) AS  "Rapp Stop Timer",
        MAX("DataValue") FILTER (WHERE "TestID" = 9 ) AS  "Rapp Pressure Setpoint",
        MAX("DataValue") FILTER (WHERE "TestID" = 73 ) AS "Forces Present in Processor",
        MAX("DataValue") FILTER (WHERE "TestID" = 74 ) AS "Forces Enabled in Processor",
        MAX("DataValue") FILTER (WHERE "TestID" = 80 ) AS "Case Drain GPM",
        MAX("DataValue") FILTER (WHERE "TestID" = 81 ) AS "Hydraulic oil temp deg F",
        MAX("DataValue") FILTER (WHERE "TestID" = 86 ) AS "Lowest Position seen during the squeeze",
        MAX("DataValue") FILTER (WHERE "TestID" = 90 ) AS "Hydraulic Unit Fluid Level",
        MAX("DataValue") FILTER (WHERE "TestID" = 91 ) AS "Hydraulic Unit Temperature",
        MAX("DataValue") FILTER (WHERE "TestID" = 104 ) AS    "Processor Low Battery",
        MAX("DataValue") FILTER (WHERE "TestID" = 200 ) AS    "GP 1 Largest High press squeeze pilot",
        MAX("DataValue") FILTER (WHERE "TestID" = 201 ) AS    "GP 2 Largest Regen Pilot pressure",
        MAX("DataValue") FILTER (WHERE "TestID" = 202 ) AS    "GP 3 Largest Squeeze pressure",
        MAX("DataValue") FILTER (WHERE "TestID" = 210 ) AS    "Largest Inner peen feet pressure in Psi",
        MAX("DataValue") FILTER (WHERE "TestID" = 211 ) AS    "Largest Outer peen feet pressure in Psi",
        MAX("DataValue") FILTER (WHERE "TestID" = 250 ) AS    "Squeeze pressure Old transducer",
        MAX("DataValue") FILTER (WHERE "TestID" = 251 ) AS    "Using GP3 for Squeeze pressure",
        MAX("DataValue") FILTER (WHERE "TestID" = 252 ) AS    "Head Position when Squeeze Pressure Achieved",
        MAX("DataValue") FILTER (WHERE "TestID" = 253 ) AS    "Max Head Position Seen during Cycle",
        MAX("DataValue") FILTER (WHERE "TestID" = 400 ) AS    "Maximum calculated mold line speed",
        MAX("DataValue") FILTER (WHERE "TestID" = 450 ) AS    "New mold ID detected",
        MAX("DataValue") FILTER (WHERE "TestID" = 451 ) AS    "New Mold IDs moldcar number",
        MAX("DataValue") FILTER (WHERE "TestID" = 452 ) AS    "New Mold ID entered at cope mold",
        MAX("DataValue") FILTER (WHERE "TestID" = 455 ) AS    "ID Mismatch system on",
        MAX("DataValue") FILTER (WHERE "TestID" = 553 ) AS    "Air Temperature",
        MAX("DataValue") FILTER (WHERE "TestID" = 555 ) AS    "Humidity",
        -1 AS "Mold Car Number"
	FROM public."Amass_ProcessVariable_CS_Master_36HR"
	WHERE "ProcessID" = 9 AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
	GROUP BY "ProcessPLCLastDateTime"
)
/* FURUTE add check drag mold/mip for first car number, then apply moldcar numbers from there (by day)*/
--CMMOrderedData AS (
--    SELECT
--        *,
--        ROW_NUMBER() OVER (
--            ORDER BY "ProcessPLCLastDateTime"
--        ) AS rn
--    FROM CMMBaseData
--),
--CMMAdjustedData AS (
--
--    -- First record
--    SELECT
--        *,
--        rn
--    FROM CMMOrderedData
--    WHERE rn = 1
--    UNION ALL
--    -- Subsequent records
--    SELECT
--        n.rn,
--        n."ProcessPLCLastDateTime",
--        n."Mold Car Number",
--        calc."AdjMoldCar",
--		--n.columns
--    FROM CMMAdjustedData a
--    INNER JOIN CMMOrderedData n
--        ON n.rn = a.rn + 1
--    CROSS JOIN LATERAL (
--        SELECT 
--            CASE
--                WHEN n."Mold Car Number" = 1 AND a."AdjMoldCar" % 467 <> 0 THEN (a."AdjMoldCar" % 467) + 1
--                WHEN (n."Mold Car Number" - a."AdjMoldCar" + 467) % 467 = 0 OR (n."Mold Car Number" - a."AdjMoldCar" + 467) % 467 > 465 THEN (a."AdjMoldCar" % 467) + 1
--                ELSE n."Mold Car Number"
--            END AS "AdjMoldCar"
--    ) calc
--),
--
--
--CMMRolloverDetection AS (
--    SELECT *,
--        LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
--    FROM CMMAdjusteddata
--),
--CMMCycleFlag AS (
--    SELECT *,
--        CASE 
--            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
--            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
--            ELSE 0 
--        END AS "CMM_Is_New_Cycle"
--    FROM CMMRolloverDetection
--)


Select  
        "ProcessPLCLastDateTime",
        "Mold Car Number",
		--SUM("CMM_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "CMM_Cycle_Counter",
        "Pattern ID",
        "Squeeze pressure",
        "Head position at pressure",
        "Stop Rapp by (1 time 2 head position 3 pressure)",
        "Rapp Stop Timer",
        "Rapp Pressure Setpoint",
        "Forces Present in Processor",
        "Forces Enabled in Processor",
        "Case Drain GPM",
        "Hydraulic oil temp deg F",
        "Lowest Position seen during the squeeze",
        "Hydraulic Unit Fluid Level",
        "Hydraulic Unit Temperature",
        "Processor Low Battery",
        "GP 1 Largest High press squeeze pilot",
        "GP 2 Largest Regen Pilot pressure",
        "GP 3 Largest Squeeze pressure",
        "Largest Inner peen feet pressure in Psi",
        "Largest Outer peen feet pressure in Psi",
        "Squeeze pressure Old transducer",
        "Using GP3 for Squeeze pressure",
        "Head Position when Squeeze Pressure Achieved",
        "Max Head Position Seen during Cycle",
        "Maximum calculated mold line speed",
        "New mold ID detected",
        "New Mold IDs moldcar number",
        "New Mold ID entered at cope mold",
        "ID Mismatch system on",
        "Air Temperature",
        "Humidity"
        --INTO public."pm_CopeMoldMachine"
		FROM CMMBaseData
    	Order by "ProcessPLCLastDateTime"