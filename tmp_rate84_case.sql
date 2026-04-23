SELECT r.CN_NUMBER, r.Cour_Id, r.Emp_No, r.CodeType, ROUND(r.Total_Amount,2), ROUND(r.Total_Weight,2), ROUND(r.OldIncentive,2) real_old, ROUND(t.OldIncentive,2) test_old, ROUND(r.NewIncentive,2) real_new, ROUND(t.NewIncentive,2) test_new, ROUND(r.FinalIncentive,2) real_final, ROUND(t.FinalIncentive,2) test_final
FROM hr_rbi_incentive_detail r
JOIN hr_rbi_incentive_detail_AC_Test t ON t.CN_NUMBER=r.CN_NUMBER AND t.Cour_Id=r.Cour_Id AND t.RateID=r.RateID
WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3 AND r.CN_NUMBER='AB0132880769';
