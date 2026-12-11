CREATE OR REPLACE PROCEDURE mlm_prep_drag_mold(p_date DATE)
LANGUAGE plpgsql
AS $$
BEGIN
    ALTER TABLE temp_results
    ADD COLUMN "Drag Mold PLC Time" timestamp,
    ADD COLUMN "Drag Mold MoldCar" NUMERIC,
    ADD COLUMN "DMM_Cycle_Counter" NUMERIC,
    ADD COLUMN "Mold Car Number" NUMERIC,
    ADD COLUMN "AdjMoldCar" NUMERIC,
    ADD COLUMN "Pattern ID" NUMERIC,
    ADD COLUMN "IDs Mold Number" NUMERIC,
    ADD COLUMN "Squeeze pressure" NUMERIC,
    ADD COLUMN "Head position at pressure" NUMERIC,
    ADD COLUMN "Stop Rapp by" NUMERIC,
    ADD COLUMN "Rapp Stop Timer" NUMERIC,
    ADD COLUMN "Rapp Pressure Setpoint" NUMERIC,
    ADD COLUMN "Flask in D2 Measurement" NUMERIC,
    ADD COLUMN "Flask in D3 Measurement" NUMERIC,
    ADD COLUMN "Drag Flask #" NUMERIC,
    ADD COLUMN "Forces Present in Processor" NUMERIC,
    ADD COLUMN "Forces Enabled in Processor" NUMERIC,
    ADD COLUMN "Lot Number" NUMERIC,
    ADD COLUMN "Hydraulic Oil Temp" NUMERIC,
    ADD COLUMN "Lowest Position during Squeeze" NUMERIC,
    ADD COLUMN "Hydraulic Unit Fluid Level" NUMERIC,
    ADD COLUMN "Hydraulic Unit Temperature" NUMERIC,
    ADD COLUMN "Time from Mold Machine to D3" NUMERIC,
    ADD COLUMN "Next Lot Number from SQL" NUMERIC,
    ADD COLUMN "Current Lot Number from SQL" NUMERIC,
    ADD COLUMN "Data Update Time" NUMERIC,
    ADD COLUMN "Processor Low Battery" NUMERIC,
    ADD COLUMN "GP1 Largest High Press Squeeze Pilot" NUMERIC,
    ADD COLUMN "GP2 Largest Regen Pilot Pressure" NUMERIC,
    ADD COLUMN "GP3 Largest Squeeze Pressure" NUMERIC,
    ADD COLUMN "Largest Inner Peen Feet Pressure" NUMERIC,
    ADD COLUMN "Largest Outer Peen Feet Pressure" NUMERIC,
    ADD COLUMN "Squeeze Pressure Old Transducer" NUMERIC,
    ADD COLUMN "Using GP3 for Squeeze Pressure" NUMERIC,
    ADD COLUMN "Maximum Calculated Mold Line Speed" NUMERIC;


    WITH RECURSIVE
    DMMBaseData AS (
        SELECT
    		("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    	    "ProcessPLCLastDateTime",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 1)   AS "Pattern ID",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 50)  AS "Mold Car Number",
    		MAX("DataValue") FILTER (WHERE "TestID" = 60)  AS "IDs Mold Number",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 2)   AS "Squeeze pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 3)   AS "Head position at pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 6)   AS "Stop Rapp by",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 8)   AS "Rapp Stop Timer",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 9)   AS "Rapp Pressure Setpoint",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 10)  AS "Flask in D2 Measurement",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 11)  AS "Flask in D3 Measurement",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 52)  AS "Drag Flask #",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 73)  AS "Forces Present in Processor",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 74)  AS "Forces Enabled in Processor",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 75)  AS "Lot Number",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 81)  AS "Hydraulic Oil Temp",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 86)  AS "Lowest Position during Squeeze",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 90)  AS "Hydraulic Unit Fluid Level",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 91)  AS "Hydraulic Unit Temperature",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 99)  AS "Time from Mold Machine to D3",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 100) AS "Next Lot Number from SQL",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 101) AS "Current Lot Number from SQL",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 103) AS "Data Update Time",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 104) AS "Processor Low Battery",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 200) AS "GP1 Largest High Press Squeeze Pilot",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 201) AS "GP2 Largest Regen Pilot Pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 202) AS "GP3 Largest Squeeze Pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 210) AS "Largest Inner Peen Feet Pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 211) AS "Largest Outer Peen Feet Pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 250) AS "Squeeze Pressure Old Transducer",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 251) AS "Using GP3 for Squeeze Pressure",
    	    MAX("DataValue") FILTER (WHERE "TestID" = 400) AS "Maximum Calculated Mold Line Speed",
    		MAX("SP") AS "Setpoint?"
    	FROM public."Amass_ProcessVariable_CS_Master"
    	WHERE "ProcessID" = 4 AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
    	GROUP BY "ProcessPLCLastDateTime"
    ),
    DMMOrderedData AS (
        SELECT
            *,
            ROW_NUMBER() OVER (
                ORDER BY "ProcessPLCLastDateTime"
            ) AS rn
        FROM DMMBaseData
    ),

    DMMAdjustedData AS (

        -- First record
        SELECT
            rn,
            "ProcessPLCLastDateTime",
            "Mold Car Number",
            "Mold Car Number" AS "AdjMoldCar",
    		"Pattern ID",
    		"IDs Mold Number",
    		"Squeeze pressure",
    		"Head position at pressure",
    		"Stop Rapp by",
    		"Rapp Stop Timer",
    		"Rapp Pressure Setpoint",
    		"Flask in D2 Measurement",
    		"Flask in D3 Measurement",
    		"Drag Flask #",
    		"Forces Present in Processor",
    		"Forces Enabled in Processor",
    		"Lot Number",
    		"Hydraulic Oil Temp",
    		"Lowest Position during Squeeze",
    		"Hydraulic Unit Fluid Level",
    		"Hydraulic Unit Temperature",
    		"Time from Mold Machine to D3",
    		"Next Lot Number from SQL",
    		"Current Lot Number from SQL",
    		"Data Update Time",
    		"Processor Low Battery",
    		"GP1 Largest High Press Squeeze Pilot",
    		"GP2 Largest Regen Pilot Pressure",
    		"GP3 Largest Squeeze Pressure",
    		"Largest Inner Peen Feet Pressure",
    		"Largest Outer Peen Feet Pressure",
    		"Squeeze Pressure Old Transducer",
    		"Using GP3 for Squeeze Pressure",
    		"Maximum Calculated Mold Line Speed"
        FROM DMMOrderedData
        WHERE rn = 1
        UNION ALL
        -- Subsequent records
        SELECT
            n.rn,
            n."ProcessPLCLastDateTime",
            n."Mold Car Number",
            calc."AdjMoldCar",
    		n."Pattern ID",
    		n."IDs Mold Number",
    		n."Squeeze pressure",
    		n."Head position at pressure",
    		n."Stop Rapp by",
    		n."Rapp Stop Timer",
    		n."Rapp Pressure Setpoint",
    		n."Flask in D2 Measurement",
    		n."Flask in D3 Measurement",
    		n."Drag Flask #",
    		n."Forces Present in Processor",
    		n."Forces Enabled in Processor",
    		n."Lot Number",
    		n."Hydraulic Oil Temp",
    		n."Lowest Position during Squeeze",
    		n."Hydraulic Unit Fluid Level",
    		n."Hydraulic Unit Temperature",
    		n."Time from Mold Machine to D3",
    		n."Next Lot Number from SQL",
    		n."Current Lot Number from SQL",
    		n."Data Update Time",
    		n."Processor Low Battery",
    		n."GP1 Largest High Press Squeeze Pilot",
    		n."GP2 Largest Regen Pilot Pressure",
    		n."GP3 Largest Squeeze Pressure",
    		n."Largest Inner Peen Feet Pressure",
    		n."Largest Outer Peen Feet Pressure",
    		n."Squeeze Pressure Old Transducer",
    		n."Using GP3 for Squeeze Pressure",
    		n."Maximum Calculated Mold Line Speed"
        FROM DMMAdjustedData a
        INNER JOIN DMMOrderedData n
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


    DMMRolloverDetection AS (
        SELECT *,
            LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
        FROM DMMAdjusteddata
    ),
    DMMCycleFlag AS (
        SELECT *,
            CASE 
                WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
                WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
                ELSE 0 
            END AS "DMM_Is_New_Cycle"
        FROM DMMRolloverDetection
    ),

    DMMOutputData AS (
        Select  
        "ProcessPLCLastDateTime",
        "Mold Car Number",
		SUM("DMM_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "DMM_Cycle_Counter",
        "AdjMoldCar",
		"Pattern ID",
		"IDs Mold Number",
		"Squeeze pressure",
		"Head position at pressure",
		"Stop Rapp by",
		"Rapp Stop Timer",
		"Rapp Pressure Setpoint",
		"Flask in D2 Measurement",
		"Flask in D3 Measurement",
		"Drag Flask #",
		"Forces Present in Processor",
		"Forces Enabled in Processor",
		"Lot Number",
		"Hydraulic Oil Temp",
		"Lowest Position during Squeeze",
		"Hydraulic Unit Fluid Level",
		"Hydraulic Unit Temperature",
		"Time from Mold Machine to D3",
		"Next Lot Number from SQL",
		"Current Lot Number from SQL",
		"Data Update Time",
		"Processor Low Battery",
		"GP1 Largest High Press Squeeze Pilot",
		"GP2 Largest Regen Pilot Pressure",
		"GP3 Largest Squeeze Pressure",
		"Largest Inner Peen Feet Pressure",
		"Largest Outer Peen Feet Pressure",
		"Squeeze Pressure Old Transducer",
		"Using GP3 for Squeeze Pressure",
		"Maximum Calculated Mold Line Speed"
		FROM DMMCycleFlag
    )


    UPDATE temp_results tr
    SET 
        "Drag Mold PLC Time" = dm."ProcessPLCLastDateTime",
        "Drag Mold MoldCar" = dm."Mold Car Number",
		"DMM_Cycle_Counter" = dm."DMM_Cycle_Counter",
        "AdjMoldCar" = dm."AdjMoldCar",
		"Pattern ID" = dm."Pattern ID",
		"IDs Mold Number" = dm."IDs Mold Number",
		"Squeeze pressure" = dm."Squeeze pressure",
		"Head position at pressure" = dm."Head position at pressure",
		"Stop Rapp by" = dm."Stop Rapp by",
		"Rapp Stop Timer" = dm."Rapp Stop Timer",
		"Rapp Pressure Setpoint" = dm."Rapp Pressure Setpoint",
		"Flask in D2 Measurement" = dm."Flask in D2 Measurement",
		"Flask in D3 Measurement" = dm."Flask in D3 Measurement",
		"Drag Flask #" = dm."Drag Flask #",
		"Forces Present in Processor" = dm."Forces Present in Processor",
		"Forces Enabled in Processor" = dm."Forces Enabled in Processor",
		"Lot Number" = dm."Lot Number",
		"Hydraulic Oil Temp" = dm."Hydraulic Oil Temp",
		"Lowest Position during Squeeze" = dm."Lowest Position during Squeeze",
		"Hydraulic Unit Fluid Level" = dm."Hydraulic Unit Fluid Level",
		"Hydraulic Unit Temperature" = dm."Hydraulic Unit Temperature",
		"Time from Mold Machine to D3" = dm."Time from Mold Machine to D3",
		"Next Lot Number from SQL" = dm."Next Lot Number from SQL",
		"Current Lot Number from SQL" = dm."Current Lot Number from SQL",
		"Data Update Time" = dm."Data Update Time",
		"Processor Low Battery" = dm."Processor Low Battery",
		"GP1 Largest High Press Squeeze Pilot" = dm."GP1 Largest High Press Squeeze Pilot",
		"GP2 Largest Regen Pilot Pressure" = dm."GP2 Largest Regen Pilot Pressure",
		"GP3 Largest Squeeze Pressure" = dm."GP3 Largest Squeeze Pressure",
		"Largest Inner Peen Feet Pressure" = dm."Largest Inner Peen Feet Pressure",
		"Largest Outer Peen Feet Pressure" = dm."Largest Outer Peen Feet Pressure",
		"Squeeze Pressure Old Transducer" = dm."Squeeze Pressure Old Transducer",
		"Using GP3 for Squeeze Pressure" = dm."Using GP3 for Squeeze Pressure",
		"Maximum Calculated Mold Line Speed" = dm."Maximum Calculated Mold Line Speed"
		FROM DMMOutputData dm
        WHERE tr."Plant MoldCar" = dm."AdjMoldCar" AND tr."Moldline Cycle" =  dm."DMM_Cycle_Counter";
END;
$$;