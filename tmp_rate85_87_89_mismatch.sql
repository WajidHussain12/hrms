SELECT r.CN_NUMBER, r.RateID, r.CodeType, ROUND(r.OldIncentive,2) real_old, ROUND(t.OldIncentive,2) test_old, ROUND(r.NewIncentive,2) real_new, ROUND(t.NewIncentive,2) test_new, ROUND(r.FinalIncentive,2) real_final, ROUND(t.FinalIncentive,2) test_final
FROM hr_rbi_incentive_detail r
JOIN hr_rbi_incentive_detail_AC_Test t ON t.CN_NUMBER=r.CN_NUMBER AND t.Cour_Id=r.Cour_Id AND t.RateID=r.RateID
WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3 AND r.RateID IN (84,85,87,89)
  AND (ABS(COALESCE(r.FinalIncentive,0)-COALESCE(t.FinalIncentive,0))>0.01 OR ABS(COALESCE(r.OldIncentive,0)-COALESCE(t.OldIncentive,0))>0.01 OR ABS(COALESCE(r.NewIncentive,0)-COALESCE(t.NewIncentive,0))>0.01)
ORDER BY r.RateID, r.CN_NUMBER
LIMIT 100;
