SELECT cn_number, cour_id, Delivery_Date, RateID, Final_Incentive
FROM hr_vas_incentive_detail_AC_Test
WHERE Station_id='00001' AND Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20'
  AND NOT EXISTS (
    SELECT 1 FROM hr_vas_incentive_detail r
    WHERE r.cn_number=hr_vas_incentive_detail_AC_Test.cn_number AND r.Station_id=hr_vas_incentive_detail_AC_Test.Station_id AND r.RateID=hr_vas_incentive_detail_AC_Test.RateID
  )
LIMIT 10;
