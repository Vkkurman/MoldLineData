

--Join onto MIP records where MIP new ladle on deck =1

Select 
	"ProcessPLCLastDateTime",
	MAX("DataValue") FILTER (WHERE "TestID" = 1) AS	"Feeder #1 (Steel 1 Borings)",
	MAX("DataValue") FILTER (WHERE "TestID" = 2) AS	"Feeder #2 (Steel 2 Oil Filters)",
	MAX("DataValue") FILTER (WHERE "TestID" = 3) AS	"Feeder #3 (Steel 3 Alloy Free)",
	MAX("DataValue") FILTER (WHERE "TestID" = 4) AS	"Feeder #4 (Sprue 1 Pigs)",
	MAX("DataValue") FILTER (WHERE "TestID" = 5) AS	"Feeder #5 (Sprue 2 Cu or Moly)",
	MAX("DataValue") FILTER (WHERE "TestID" = 6) AS	"Feeder #6 (Sprue 3 D4512)",
	MAX("DataValue") FILTER (WHERE "TestID" = 7) AS	"Metallics tare weight",
	MAX("DataValue") FILTER (WHERE "TestID" = 8) AS	"Metallics total weight",
	MAX("DataValue") FILTER (WHERE "TestID" = 9) AS	"Feeder #7 (Alloy 1)",
	MAX("DataValue") FILTER (WHERE "TestID" = 10) AS	"Feeder #8 (Alloy 2)",
	MAX("DataValue") FILTER (WHERE "TestID" = 11) AS	"Feeder #9 (Alloy 3)",
	MAX("DataValue") FILTER (WHERE "TestID" = 12) AS	"Feeder #10 (Alloy 4)",
	MAX("DataValue") FILTER (WHERE "TestID" = 13) AS	"Feeder #11 (Alloy 5)",
	MAX("DataValue") FILTER (WHERE "TestID" = 14) AS	"Alloy tare weight",
	MAX("DataValue") FILTER (WHERE "TestID" = 15) AS	"Alloy Total Weight",
	MAX("DataValue") FILTER (WHERE "TestID" = 16) AS	"South Coke Feeder",
	MAX("DataValue") FILTER (WHERE "TestID" = 17) AS	"Stone Feeder",
	MAX("DataValue") FILTER (WHERE "TestID" = 18) AS	"North Coke Feeder",
	MAX("DataValue") FILTER (WHERE "TestID" = 19) AS	"Non Metallics tare weight",
	MAX("DataValue") FILTER (WHERE "TestID" = 20) AS	"Non Metallics total weight",
	MAX("DataValue") FILTER (WHERE "TestID" = 21) AS	"Feeder #1 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 22) AS	"Feeder #2 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 23) AS	"Feeder #3 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 24) AS	"Feeder #4 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 25) AS	"Feeder #5 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 26) AS	"Feeder #6 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 27) AS	"Feeder #7 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 28) AS	"Feeder #8 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 29) AS	"Feeder #9 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 30) AS	"Feeder #10 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 31) AS	"Feeder #11 Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 32) AS	"South Coke Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 33) AS	"Stone Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 34) AS	"North Coke Comp Setpoint",
	MAX("DataValue") FILTER (WHERE "TestID" = 35) AS	"Test35",
	MAX("DataValue") FILTER (WHERE "TestID" = 36) AS	"Test36",
	MAX("DataValue") FILTER (WHERE "TestID" = 37) AS	"Coke Bump",
	MAX("DataValue") FILTER (WHERE "TestID" = 38) AS	"Storage Feeder empty time"
FROM public."Amass_ProcessVariable_CS_Master"
	WHERE "ProcessID" = 50 AND  "ProcessPLCLastDateTime" > NOW() - INTERVAL '14 days'
	GROUP BY "ProcessPLCLastDateTime"
	Order by "ProcessPLCLastDateTime"