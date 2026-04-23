SELECT 'REAL' src, RateID, COUNT(*), ROUND(SUM(OldIncentive),2), ROUND(SUM(NewIncentive),2), ROUND(SUM(FinalIncentive),2)
FROM hr_rbi_incentive_detail WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID IN (90,91) GROUP BY RateID
UNION ALL
SELECT 'TEST' src, RateID, COUNT(*), ROUND(SUM(OldIncentive),2), ROUND(SUM(NewIncentive),2), ROUND(SUM(FinalIncentive),2)
FROM hr_rbi_incentive_detail_AC_Test WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID IN (90,91) GROUP BY RateID
ORDER BY src, RateID;
