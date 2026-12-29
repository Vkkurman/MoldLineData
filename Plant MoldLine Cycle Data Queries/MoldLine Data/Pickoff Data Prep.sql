WITH POFAggregatedData AS (
    SELECT
    ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    MAX("DataValue") FILTER (WHERE "TestID" = 1) AS    "Pattern ID",
    MAX("DataValue") FILTER (WHERE "TestID" = 5) AS    "Maximum Mold line position seen (Encoder)",
    MAX("DataValue") FILTER (WHERE "TestID" = 6) AS    "Mold line position for last flask to flask overtravel ",
    MAX("DataValue") FILTER (WHERE "TestID" = 7) AS    "Mold line position for not up in time fault",
    MAX("DataValue") FILTER (WHERE "TestID" = 8) AS    "Mold line position for not down in time fault",
    MAX("DataValue") FILTER (WHERE "TestID" = 50) AS   "Mold Car Number",
    MAX("DataValue") FILTER (WHERE "TestID" = 56) AS   "Mold Conv line speed",
    MAX("DataValue") FILTER (WHERE "TestID" = 73) AS   "Forces Present in Processor",
    MAX("DataValue") FILTER (WHERE "TestID" = 74) AS   "Forces Enabled in Processor",
    MAX("DataValue") FILTER (WHERE "TestID" = 81) AS   "Hydraulic oil temp deg F",
    MAX("DataValue") FILTER (WHERE "TestID" = 104) AS  "Processor Low Battery",
    MAX("DataValue") FILTER (WHERE "TestID" = 112) AS  "Pallet Brush Motor Amps",
    MAX("DataValue") FILTER (WHERE "TestID" = 113) AS  "Pallet Brush Motor Max Amps Seen",
    MAX("DataValue") FILTER (WHERE "TestID" = 114) AS  "Pickoff Lift North Max Valve Output Up Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 115) AS  "Pickoff Lift North Min Valve Output Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 116) AS  "Pickoff Lift South Max Valve Output Up Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 117) AS  "Pickoff Lift South Min Valve Output Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 118) AS  "Rollerbars North Max Valve Output Up Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 119) AS  "Rollerbars North Min Valve Output Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 120) AS  "Rollerbars South Max Valve Output Up Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 121) AS  "Rollerbars South Min Valve Output Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 122) AS  "TEST122",
    MAX("DataValue") FILTER (WHERE "TestID" = 123) AS  "TEST123",
    MAX("DataValue") FILTER (WHERE "TestID" = 124) AS  "TEST124",
    MAX("DataValue") FILTER (WHERE "TestID" = 125) AS  "TEST125",
    MAX("DataValue") FILTER (WHERE "TestID" = 126) AS  "TEST126",
    MAX("DataValue") FILTER (WHERE "TestID" = 127) AS  "TEST127",
    MAX("DataValue") FILTER (WHERE "TestID" = 128) AS  "TEST128",
    MAX("DataValue") FILTER (WHERE "TestID" = 129) AS  "TEST129",
    MAX("DataValue") FILTER (WHERE "TestID" = 130) AS  "Pickoff Lift Position Difference Up",
    MAX("DataValue") FILTER (WHERE "TestID" = 131) AS  "Pickoff Lift Position Difference Down",
    MAX("DataValue") FILTER (WHERE "TestID" = 132) AS  "Pickoff Lift North Max Spool Position Up Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 133) AS  "Pickoff Lift North Max Spool Position Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 134) AS  "Pickoff Lift South Max Spool Position Up Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 135) AS  "Pickoff Lift South Max Spool Position Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 140) AS  "Differential North Position at Error Down direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 141) AS  "Differential South position at Error Down Direction",
    MAX("DataValue") FILTER (WHERE "TestID" = 150) AS  "Dumper flip mode enabled",
    MAX("DataValue") FILTER (WHERE "TestID" = 200) AS  "Conveyor Section 1A Max Current seen",
    MAX("DataValue") FILTER (WHERE "TestID" = 201) AS  "Conveyor Section 1B Max Current seen",
    MAX("DataValue") FILTER (WHERE "TestID" = 202) AS  "Conveyor Section 2 Max Current seen",
    MAX("DataValue") FILTER (WHERE "TestID" = 203) AS  "Conveyor Section Punchout Max Current seen",
    MAX("DataValue") FILTER (WHERE "TestID" = 400) AS  "Maximum calculated mold line speed",
    MAX("DataValue") FILTER (WHERE "TestID" = 500) AS  "Punchout Prox status (1-Both good 2-North bad 3-South bad)"
    FROM public."Amass_ProcessVariable_CS_Master_36HR"
    WHERE 
    "ProcessID" = 29
    AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
    GROUP BY "ProcessPLCLastDateTime"
),
POFRolloverDetection AS (
    SELECT *,
        LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
    FROM POFAggregatedData
),
POFCycleFlag AS (
    SELECT *,
        CASE 
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
            ELSE 0 
        END AS "POF_Is_New_Cycle"
    FROM POFRolloverDetection
)



--join section
SELECT 
	("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    "Mold Car Number",
	SUM("POF_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "POF_Cycle_Counter",
	"Pattern ID",
    "Maximum Mold line position seen (Encoder)",
    "Mold line position for last flask to flask overtravel ",
    "Mold line position for not up in time fault",
    "Mold line position for not down in time fault",
    "Mold Car Number",
    "Mold Conv line speed",
    "Forces Present in Processor",
    "Forces Enabled in Processor",
    "Hydraulic oil temp deg F",
    "Processor Low Battery",
    "Pallet Brush Motor Amps",
    "Pallet Brush Motor Max Amps Seen",
    "Pickoff Lift North Max Valve Output Up Direction",
    "Pickoff Lift North Min Valve Output Down Direction",
    "Pickoff Lift South Max Valve Output Up Direction",
    "Pickoff Lift South Min Valve Output Down Direction",
    "Rollerbars North Max Valve Output Up Direction",
    "Rollerbars North Min Valve Output Down Direction",
    "Rollerbars South Max Valve Output Up Direction",
    "Rollerbars South Min Valve Output Down Direction",
    "TEST122",
    "TEST123",
    "TEST124",
    "TEST125",
    "TEST126",
    "TEST127",
    "TEST128",
    "TEST129",
    "Pickoff Lift Position Difference Up",
    "Pickoff Lift Position Difference Down",
    "Pickoff Lift North Max Spool Position Up Direction",
    "Pickoff Lift North Max Spool Position Down Direction",
    "Pickoff Lift South Max Spool Position Up Direction",
    "Pickoff Lift South Max Spool Position Down Direction",
    "Differential North Position at Error Down direction",
    "Differential South position at Error Down Direction",
    "Dumper flip mode enabled",
    "Conveyor Section 1A Max Current seen",
    "Conveyor Section 1B Max Current seen",
    "Conveyor Section 2 Max Current seen",
    "Conveyor Section Punchout Max Current seen",
    "Maximum calculated mold line speed",
    "Punchout Prox status (1-Both good 2-North bad 3-South bad)"
    INTO public."pm_Pickoff"
FROM POFCycleFlag

ORDER BY "ProcessPLCLastDateTime";