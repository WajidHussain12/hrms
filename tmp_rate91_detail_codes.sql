SELECT 'REAL' src, cn_number, Emp_No, Cour_Id, CodeType, RBIClinetID, ROUND(Total_Weight,2) wt, ROUND(OldIncentive,2) oldi
FROM hr_rbi_incentive_detail
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=91
ORDER BY CodeType, Emp_No, cn_number;
SELECT 'TEST' src, cn_number, Emp_No, Cour_Id, CodeType, RBIClinetID, ROUND(Total_Weight,2) wt, ROUND(OldIncentive,2) oldi
FROM hr_rbi_incentive_detail_AC_Test
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=91
ORDER BY CodeType, Emp_No, cn_number;
