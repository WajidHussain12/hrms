SELECT Station_id, COUNT(*) cnt, ROUND(SUM(OldIncentive),2) old_total, ROUND(MIN(OldIncentive),2) min_old, ROUND(MAX(OldIncentive),2) max_old
FROM hr_rbi_incentive_detail
WHERE Year=2026 AND Month=3 AND RateID=91 AND CodeType=5
GROUP BY Station_id
ORDER BY cnt DESC
LIMIT 20;
