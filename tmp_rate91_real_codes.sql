SELECT DISTINCT Cour_Id, Emp_No, RateID, ClientAcntOpen, CodeType, RBIClinetID, ShipmentCategory, Total_Weight, OldIncentive, NewIncentive, FinalIncentive
FROM hr_rbi_incentive_detail
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND RateID IN (90,91) AND FinalIncentive=5
LIMIT 30;
