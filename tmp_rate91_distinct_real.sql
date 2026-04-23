SELECT ROUND(OldIncentive,2) old_val, COUNT(*) cnt, MIN(Total_Weight), MAX(Total_Weight)
FROM hr_rbi_incentive_detail
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=91
GROUP BY ROUND(OldIncentive,2)
ORDER BY old_val;
SELECT ROUND(OldIncentive,2) old_val, COUNT(*) cnt, MIN(Total_Weight), MAX(Total_Weight)
FROM hr_rbi_incentive_detail_AC_Test
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=91
GROUP BY ROUND(OldIncentive,2)
ORDER BY old_val;
