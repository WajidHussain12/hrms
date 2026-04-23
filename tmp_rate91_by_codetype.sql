SELECT 'REAL' src, CodeType, COUNT(*), ROUND(SUM(OldIncentive),2), ROUND(MIN(OldIncentive),2), ROUND(MAX(OldIncentive),2), GROUP_CONCAT(DISTINCT Emp_No ORDER BY Emp_No SEPARATOR ',')
FROM hr_rbi_incentive_detail
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=91
GROUP BY CodeType
UNION ALL
SELECT 'TEST' src, CodeType, COUNT(*), ROUND(SUM(OldIncentive),2), ROUND(MIN(OldIncentive),2), ROUND(MAX(OldIncentive),2), GROUP_CONCAT(DISTINCT Emp_No ORDER BY Emp_No SEPARATOR ',')
FROM hr_rbi_incentive_detail_AC_Test
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=91
GROUP BY CodeType
ORDER BY src, CodeType;
