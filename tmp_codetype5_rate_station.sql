SELECT Station_id, RateID, COUNT(*) cnt, ROUND(MIN(OldIncentive),2) min_old, ROUND(MAX(OldIncentive),2) max_old
FROM hr_rbi_incentive_detail
WHERE Year=2026 AND Month=3 AND CodeType=5 AND RateID IN (85,87,89,91)
GROUP BY Station_id, RateID
HAVING MIN(OldIncentive)=MAX(OldIncentive)
ORDER BY RateID, cnt DESC
LIMIT 50;
