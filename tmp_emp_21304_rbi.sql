SELECT 'REAL' src, cn_number, Cour_Id, RateID, Emp_No, ROUND(OldIncentive,2), ROUND(NewIncentive,2), ROUND(FinalIncentive,2)
FROM hr_rbi_incentive_detail WHERE Station_id='00001' AND Year=2026 AND Month=3 AND Emp_No='00000000021304'
UNION ALL
SELECT 'TEST' src, cn_number, Cour_Id, RateID, Emp_No, ROUND(OldIncentive,2), ROUND(NewIncentive,2), ROUND(FinalIncentive,2)
FROM hr_rbi_incentive_detail_AC_Test WHERE Station_id='00001' AND Year=2026 AND Month=3 AND Emp_No='00000000021304'
ORDER BY cn_number, RateID, src;
