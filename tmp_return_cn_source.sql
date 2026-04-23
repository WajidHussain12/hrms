SELECT CN_NUMBER, COURIER_ID, STATUS, Year, Month, Station_id
FROM hr_codreturn_consignments_AC_Test
WHERE CN_NUMBER='AB7525276494';
SELECT a.CN_NUMBER, a.COURIER_ID, a.STATUS, a.Year, a.Month, a.Station_id
FROM hr_codreturn_consignments a
WHERE a.CN_NUMBER='AB7525276494';
