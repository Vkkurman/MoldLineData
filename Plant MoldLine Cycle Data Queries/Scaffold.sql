WITH RECURSIVE
params AS (
    SELECT 467 AS n_iterations, --Number of MoldCars
   (SELECT COUNT (*) FROM public."Amass_ProcessVariable_CS_Master" WHERE ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = '2026-11-24' AND "ProcessID" = 2 and "TestID" = 50 AND "DataValue" = 1)+2 AS n_series
),
scaffold AS (
    SELECT g.i,
           sn.seriesnum
    FROM params p
    CROSS JOIN LATERAL generate_series(1, p.n_iterations) AS g(i)
    CROSS JOIN LATERAL generate_series(1, p.n_series) AS sn(seriesnum)
)



SELECT 
	s.seriesnum as "loop", 
	s.i AS "Plant Mold Car"
FROM scaffold s

Order by "loop", "Plant Mold Car"