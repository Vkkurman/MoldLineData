WITH SEPAggregatedData AS (
    SELECT
    ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    MAX("DataValue") FILTER (WHERE "TestID" = 1) AS     "Pattern ID",
    MAX("DataValue") FILTER (WHERE "TestID" = 2) AS     "Clamp prox faulted",
    MAX("DataValue") FILTER (WHERE "TestID" = 10) AS    "Conveyor pulses at start",
    MAX("DataValue") FILTER (WHERE "TestID" = 14) AS    "Cooling Time ON Line",
    MAX("DataValue") FILTER (WHERE "TestID" = 40) AS    "Servo photo eye on before OK to extend",
    MAX("DataValue") FILTER (WHERE "TestID" = 41) AS    "Time servo photo was on before OK to extend",
    MAX("DataValue") FILTER (WHERE "TestID" = 50) AS    "Mold Car Number",
    MAX("DataValue") FILTER (WHERE "TestID" = 52) AS    "Drag Flask #",
    MAX("DataValue") FILTER (WHERE "TestID" = 60) AS    "Skipped Mold Requires Verification",
    MAX("DataValue") FILTER (WHERE "TestID" = 61) AS    "Skipped mold was verified",
    MAX("DataValue") FILTER (WHERE "TestID" = 73) AS    "Forces Present in Processor",
    MAX("DataValue") FILTER (WHERE "TestID" = 74) AS    "Forces Enabled in Processor",
    MAX("DataValue") FILTER (WHERE "TestID" = 75) AS    "Stop tag installed",
    MAX("DataValue") FILTER (WHERE "TestID" = 104) AS       "Processor Low Battery",
    MAX("DataValue") FILTER (WHERE "TestID" = 150) AS       "Mold car number at the Separator profile",
    MAX("DataValue") FILTER (WHERE "TestID" = 151) AS       "MIP in Manual, lab verification required",
    MAX("DataValue") FILTER (WHERE "TestID" = 152) AS       "MIP in manual, Lab has verified the mold",
    MAX("DataValue") FILTER (WHERE "TestID" = 200) AS       "SE UnClamp Safety Pre Centering",
    MAX("DataValue") FILTER (WHERE "TestID" = 201) AS       "SW UnClamp Safety Pre Centering",
    MAX("DataValue") FILTER (WHERE "TestID" = 203) AS       "TEST203",
    MAX("DataValue") FILTER (WHERE "TestID" = 205) AS       "SE Unclamp Safety New",
    MAX("DataValue") FILTER (WHERE "TestID" = 206) AS       "SW Unclamp Safety New",
    MAX("DataValue") FILTER (WHERE "TestID" = 211) AS       "NW Clamp Safety",
    MAX("DataValue") FILTER (WHERE "TestID" = 215) AS       "Safety Unclamp sensors enabled",
    MAX("DataValue") FILTER (WHERE "TestID" = 400) AS       "Maximum calculated mold line speed",
    MAX("DataValue") FILTER (WHERE "TestID" = 500) AS       "Control Panel temp",
    MAX("DataValue") FILTER (WHERE "TestID" = 600) AS       "Separator cycle start laser old v new trigger time"

    FROM public."Amass_ProcessVariable_CS_Master_36HR"
    WHERE 
    "ProcessID" = 7
    --AND ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-12'
    GROUP BY "ProcessPLCLastDateTime"
),
SEPRolloverDetection AS (
    SELECT *,
        LAG("Mold Car Number") OVER (ORDER BY "ProcessPLCLastDateTime") AS "Prev_Car_Number"
    FROM SEPAggregatedData
),
SEPCycleFlag AS (
    SELECT *,
        CASE 
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" = 467 THEN 1
            WHEN "Mold Car Number" = 1 AND "Prev_Car_Number" IS NULL THEN 1 -- Handles the very first row of the day
            ELSE 0 
        END AS "SEP_Is_New_Cycle"
    FROM SEPRolloverDetection
)



--join section
SELECT 
	("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date AS "SpoDay",
    "ProcessPLCLastDateTime",
    "Mold Car Number",
	SUM("SEP_Is_New_Cycle") OVER (ORDER BY "ProcessPLCLastDateTime") +1 AS "SEP_Cycle_Counter",
	"Pattern ID",
    "Clamp prox faulted",
    "Conveyor pulses at start",
    "Cooling Time ON Line",
    "Servo photo eye on before OK to extend",
    "Time servo photo was on before OK to extend",
    "Drag Flask #",
    "Skipped Mold Requires Verification",
    "Skipped mold was verified",
    "Forces Present in Processor",
    "Forces Enabled in Processor",
    "Stop tag installed",
    "Processor Low Battery",
    "Mold car number at the Separator profile",
    "MIP in Manual, lab verification required",
    "MIP in manual, Lab has verified the mold",
    "SE UnClamp Safety Pre Centering",
    "SW UnClamp Safety Pre Centering",
    "TEST203",
    "SE Unclamp Safety New",
    "SW Unclamp Safety New",
    "NW Clamp Safety",
    "Safety Unclamp sensors enabled",
    "Maximum calculated mold line speed",
    "Control Panel temp",
    "Separator cycle start laser old v new trigger time"
    --INTO public."pm_Seperator"
FROM SEPCycleFlag

ORDER BY "ProcessPLCLastDateTime";