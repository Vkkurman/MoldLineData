


CREATE OR REPLACE PROCEDURE mlm_prep_scaffold(p_date DATE)
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE IF EXISTS temp_results;

    CREATE TEMP TABLE temp_results AS
    WITH params AS (
        SELECT 
        467 AS n_iterations, 
        (SELECT COUNT(*) FROM public."Amass_ProcessVariable_CS_Master" WHERE ("ProcessPLCLastDateTime" - INTERVAL '3 hours')::date = p_date AND "ProcessID" = 2 AND "TestID" = 50 AND "DataValue" = 1) + 2 AS n_series
    ),
    scaffold AS (
        SELECT g.i,
               sn.seriesnum
        FROM params p
        CROSS JOIN LATERAL generate_series(1, p.n_iterations) AS g(i)
        CROSS JOIN LATERAL generate_series(1, p.n_series) AS sn(seriesnum)
    )
    SELECT i AS "Plant MoldCar",
           seriesnum AS "Moldline Cycle"
    FROM scaffold;
END;
$$;