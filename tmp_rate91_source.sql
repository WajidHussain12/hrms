SELECT CN_NUMBER, Cour_Id, RateID, OldIncentive, NewIncentive, FinalIncentive, ClientAcntOpen, CodeType, RBIClinetID, ShipmentCategory, Total_Amount, Total_Weight
FROM hr_rbi_incentive_detail_AC_Test
WHERE Station_id='00001' AND Year=2026 AND Month=3 AND CN_NUMBER IN ('AB0722941365','AB0722941368','AB0722941369','AB0722941370','AB0722941378','AB0722941381','AB0722941382','AB0722941383')
ORDER BY CN_NUMBER;
