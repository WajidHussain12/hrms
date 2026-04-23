SELECT COALESCE(r.RateID,t.RateID) RateID,
       COALESCE(r.CodeType,t.CodeType) CodeType,
       COALESCE(r.cnt,0) real_cnt,
       COALESCE(t.cnt,0) test_cnt,
       ROUND(COALESCE(r.old_total,0),2) real_old,
       ROUND(COALESCE(t.old_total,0),2) test_old,
       ROUND(COALESCE(r.new_total,0),2) real_new,
       ROUND(COALESCE(t.new_total,0),2) test_new,
       ROUND(COALESCE(r.final_total,0),2) real_final,
       ROUND(COALESCE(t.final_total,0),2) test_final
FROM (
  SELECT RateID, CodeType, COUNT(*) cnt, SUM(OldIncentive) old_total, SUM(NewIncentive) new_total, SUM(FinalIncentive) final_total
  FROM hr_rbi_incentive_detail
  WHERE Station_id='00001' AND Year=2026 AND Month=3
  GROUP BY RateID, CodeType
) r
LEFT JOIN (
  SELECT RateID, CodeType, COUNT(*) cnt, SUM(OldIncentive) old_total, SUM(NewIncentive) new_total, SUM(FinalIncentive) final_total
  FROM hr_rbi_incentive_detail_AC_Test
  WHERE Station_id='00001' AND Year=2026 AND Month=3
  GROUP BY RateID, CodeType
) t ON t.RateID=r.RateID AND t.CodeType=r.CodeType
UNION ALL
SELECT COALESCE(r.RateID,t.RateID) RateID,
       COALESCE(r.CodeType,t.CodeType) CodeType,
       COALESCE(r.cnt,0) real_cnt,
       COALESCE(t.cnt,0) test_cnt,
       ROUND(COALESCE(r.old_total,0),2), ROUND(COALESCE(t.old_total,0),2), ROUND(COALESCE(r.new_total,0),2), ROUND(COALESCE(t.new_total,0),2), ROUND(COALESCE(r.final_total,0),2), ROUND(COALESCE(t.final_total,0),2)
FROM (
  SELECT RateID, CodeType, COUNT(*) cnt, SUM(OldIncentive) old_total, SUM(NewIncentive) new_total, SUM(FinalIncentive) final_total
  FROM hr_rbi_incentive_detail
  WHERE Station_id='00001' AND Year=2026 AND Month=3
  GROUP BY RateID, CodeType
) r
RIGHT JOIN (
  SELECT RateID, CodeType, COUNT(*) cnt, SUM(OldIncentive) old_total, SUM(NewIncentive) new_total, SUM(FinalIncentive) final_total
  FROM hr_rbi_incentive_detail_AC_Test
  WHERE Station_id='00001' AND Year=2026 AND Month=3
  GROUP BY RateID, CodeType
) t ON t.RateID=r.RateID AND t.CodeType=r.CodeType
WHERE r.RateID IS NULL
ORDER BY RateID, CodeType;
