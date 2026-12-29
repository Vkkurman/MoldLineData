
SELECT 
mip.*,
sla.*
FROM public."pm_MIP" mip
LEFT JOIN (
    SELECT
    *
    FROM public."pm_SpoLadleAddition"
) sla
--remove new ladle flag to extend ladle rows onto all subsequent mip records
ON mip."LadleID" = sla."LadleID" AND mip."New Ladle on the MIP Deck" = 1
ORDER BY mip."ProcessPLCLastDateTime"