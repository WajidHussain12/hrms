SELECT 'ROUTE' rec_type, Emp_No, citycode, RouteCode, LocationId, CodeType, fromdate, todate
FROM hr_employeeroutecode
WHERE Emp_No IN ('00000000006582','00000000020488','00000000021304','00000000037882','00000000048509','00000000051520')
ORDER BY Emp_No, fromdate, todate;
SELECT 'LOC' rec_type, Emp_No, LocationId, FromDate, ToDate
FROM hr_employeelocationdetails
WHERE Emp_No IN ('00000000006582','00000000020488','00000000021304','00000000037882','00000000048509','00000000051520')
ORDER BY Emp_No, FromDate, ToDate;
