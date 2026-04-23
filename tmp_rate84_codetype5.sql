SELECT CN_NUMBER, ROUND(Total_Amount,2) amt, ROUND(Total_Weight,2) wt, ROUND(OldIncentive,2) real_old, ROUND(NewIncentive,2) real_new, ROUND(FinalIncentive,2) real_final
FROM hr_rbi_incentive_detail
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=84 AND CodeType=5 AND ABS(FinalIncentive-7.59)<0.01;
SELECT CN_NUMBER, ROUND(Total_Amount,2) amt, ROUND(Total_Weight,2) wt, ROUND(OldIncentive,2) test_old, ROUND(NewIncentive,2) test_new, ROUND(FinalIncentive,2) test_final
FROM hr_rbi_incentive_detail_AC_Test
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID=84 AND CodeType=5 AND ABS(FinalIncentive-7.59)<0.01;
