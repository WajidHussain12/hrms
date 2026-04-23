SELECT RateID, COUNT(*) cnt, ROUND(SUM(OldIncentive),2) old_total, ROUND(MIN(OldIncentive),2) min_old, ROUND(MAX(OldIncentive),2) max_old
FROM hr_rbi_incentive_detail
WHERE Year=2026 AND Month=3 AND CodeType=5 AND RateID IN (85,87,89,91)
GROUP BY RateID
ORDER BY RateID;
SELECT RateID, ROUND(OldIncentive,2) old_val, COUNT(*) cnt
FROM hr_rbi_incentive_detail
WHERE Year=2026 AND Month=3 AND CodeType=5 AND RateID IN (85,87,89,91)
GROUP BY RateID, ROUND(OldIncentive,2)
ORDER BY RateID, old_val
LIMIT 100;
