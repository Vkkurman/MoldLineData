
SELECT 
mip."SpoDay",
mip."ProcessPLCLastDateTime",
mip."Mold Car Number",
mip."Mold Number",
mip."PartID",
mip."MIP_Cycle_Counter",
son."ProcessPLCLastDateTime",
ccl."ProcessPLCLastDateTime",
sla."ProcessPLCLastDateTime"
FROM public."pm_MIP" mip
LEFT JOIN (
    SELECT
    *
    FROM public."pm_SetOn"
) son
ON mip."Mold Car Number" = son."Mold Car Number" AND mip."MIP_Cycle_Counter" = son."SON_Cycle_Counter" 
LEFT JOIN (
    SELECT
    *
    FROM public."pm_CopeCloser"
) ccl
ON mip."Mold Car Number" = ccl."Mold Car Number" AND mip."MIP_Cycle_Counter" = ccl."CCL_Cycle_Counter" 
LEFT JOIN (
    SELECT
    *
    FROM public."pm_SpoLadleAddition"
) sla
--remove new ladle flag to extend ladle rows onto all subsequent mip records
ON mip."LadleID"-1 = sla."LadleID" AND mip."New Ladle on the MIP Deck" = 1

ORDER BY mip."ProcessPLCLastDateTime"