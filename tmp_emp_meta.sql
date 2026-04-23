SELECT eld.Emp_No, eld.WorkingDays, IFNULL(eel.CommissionId,-1) CommissionId, IFNULL(eel.IsEligible,-1) IsEligible, eld.LocationId, hc.Code citycode
FROM hr_employeelocationdetails eld
LEFT JOIN hr_empcommissioneligibility eel ON eel.EmpNo = eld.Emp_No
LEFT JOIN hr_city hc ON hc.station_id = eld.LocationId
WHERE eld.ToDate IS NULL AND eld.Emp_No IN ('00000000006582','00000000020488','00000000037882','00000000048509','00000000051520');
