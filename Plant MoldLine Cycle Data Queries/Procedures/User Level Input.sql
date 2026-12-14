CREATE OR REPLACE PROCEDURE mlm_run_all_data_preps(target_date DATE)
LANGUAGE plpgsql
AS $$
BEGIN
    -- can add parameters based on QMS id
    CALL mlm_prep_scaffold(Target_date);
    CALL mlm_prep_drag_mold(target_date);
    CALL mlm_mip_data_prep(target_date);
    --CALL mold_conv_data_prep(target_date);
    --CALL set_on_data_prep(target_date);
END;
$$;