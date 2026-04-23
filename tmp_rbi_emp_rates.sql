SELECT 'REAL' src, Cour_Id, Emp_No, RateID, COUNT(*), ROUND(SUM(OldIncentive),2), ROUND(SUM(NewIncentive),2), ROUND(SUM(FinalIncentive),2)
FROM hr_rbi_incentive_detail WHERE Station_id='00001' AND Year=2026 AND Month=3 AND Emp_No IN ('00000000006582','00000000020488','00000000037882','00000000048509','00000000051520') GROUP BY Cour_Id, Emp_No, RateID
UNION ALL
SELECT 'TEST' src, Cour_Id, Emp_No, RateID, COUNT(*), ROUND(SUM(OldIncentive),2), ROUND(SUM(NewIncentive),2), ROUND(SUM(FinalIncentive),2)
FROM hr_rbi_incentive_detail_AC_Test WHERE Station_id='00001' AND Year=2026 AND Month=3 AND Emp_No IN ('00000000006582','00000000020488','00000000037882','00000000048509','00000000051520') GROUP BY Cour_Id, Emp_No, RateID
ORDER BY src, Emp_No, Cour_Id, RateID;
