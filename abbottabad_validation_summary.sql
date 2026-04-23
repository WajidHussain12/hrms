SELECT 'VALIDATION_SUMMARY' AS section;

SELECT * FROM (
    SELECT 'hr_cash_consignments' AS table_name,
           (SELECT COUNT(*) FROM lcs_hr.hr_cash_consignments WHERE Station_id='00001' AND DATE(billing_date) BETWEEN '2026-02-21' AND '2026-03-20') AS real_rows,
           (SELECT COUNT(*) FROM lcs_hr.hr_cash_consignments_AC_Test WHERE Station_id='00001' AND DATE(billing_date) BETWEEN '2026-02-21' AND '2026-03-20') AS test_rows,
           (SELECT COUNT(*) FROM lcs_hr.hr_cash_consignments r WHERE r.Station_id='00001' AND DATE(r.billing_date) BETWEEN '2026-02-21' AND '2026-03-20' AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_cash_consignments_AC_Test t WHERE t.cn_number=r.cn_number AND t.Station_id=r.Station_id)) AS real_only_count,
           (SELECT COUNT(*) FROM lcs_hr.hr_cash_consignments_AC_Test t WHERE t.Station_id='00001' AND DATE(t.billing_date) BETWEEN '2026-02-21' AND '2026-03-20' AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_cash_consignments r WHERE r.cn_number=t.cn_number AND r.Station_id=t.Station_id)) AS test_only_count,
           (SELECT COUNT(*) FROM lcs_hr.hr_cash_consignments r INNER JOIN lcs_hr.hr_cash_consignments_AC_Test t ON t.cn_number=r.cn_number AND t.Station_id=r.Station_id WHERE r.Station_id='00001' AND DATE(r.billing_date) BETWEEN '2026-02-21' AND '2026-03-20' AND (COALESCE(r.cour_id,'')!=COALESCE(t.cour_id,'') OR COALESCE(r.BaseCommission,0)!=COALESCE(t.BaseCommission,0) OR COALESCE(r.VASCommission,0)!=COALESCE(t.VASCommission,0) OR COALESCE(r.MTDCommission,0)!=COALESCE(t.MTDCommission,0) OR COALESCE(r.InsuranceCommission,0)!=COALESCE(t.InsuranceCommission,0) OR COALESCE(r.Gross_Amount,0)!=COALESCE(t.Gross_Amount,0) OR COALESCE(r.Billing_Type,'')!=COALESCE(t.Billing_Type,''))) AS mismatch_count
    UNION ALL
    SELECT 'hr_vas_incentive_detail',
           (SELECT COUNT(*) FROM lcs_hr.hr_vas_incentive_detail WHERE Station_id='00001' AND Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20'),
           (SELECT COUNT(*) FROM lcs_hr.hr_vas_incentive_detail_AC_Test WHERE Station_id='00001' AND Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20'),
           (SELECT COUNT(*) FROM lcs_hr.hr_vas_incentive_detail r WHERE r.Station_id='00001' AND r.Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20' AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_vas_incentive_detail_AC_Test t WHERE t.cn_number=r.cn_number AND t.Station_id=r.Station_id AND t.RateID=r.RateID)),
           (SELECT COUNT(*) FROM lcs_hr.hr_vas_incentive_detail_AC_Test t WHERE t.Station_id='00001' AND t.Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20' AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_vas_incentive_detail r WHERE r.cn_number=t.cn_number AND r.Station_id=t.Station_id AND r.RateID=t.RateID)),
           (SELECT COUNT(*) FROM lcs_hr.hr_vas_incentive_detail r INNER JOIN lcs_hr.hr_vas_incentive_detail_AC_Test t ON t.cn_number=r.cn_number AND t.Station_id=r.Station_id AND t.RateID=r.RateID WHERE r.Station_id='00001' AND r.Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20' AND (COALESCE(r.Final_Incentive,0)!=COALESCE(t.Final_Incentive,0) OR COALESCE(r.IncentiveRate,0)!=COALESCE(t.IncentiveRate,0)))
    UNION ALL
    SELECT 'hr_cod_consignments',
           (SELECT COUNT(*) FROM lcs_hr.hr_cod_consignments WHERE Arivl_Dest='00001' AND Cyear=2026 AND CMonth=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_cod_consignments_AC_Test WHERE Arivl_Dest='00001' AND Cyear=2026 AND CMonth=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_cod_consignments r WHERE r.Arivl_Dest='00001' AND r.Cyear=2026 AND r.CMonth=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_cod_consignments_AC_Test t WHERE t.CN_Number=r.CN_Number)),
           (SELECT COUNT(*) FROM lcs_hr.hr_cod_consignments_AC_Test t WHERE t.Arivl_Dest='00001' AND t.Cyear=2026 AND t.CMonth=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_cod_consignments r WHERE r.CN_Number=t.CN_Number)),
           (SELECT COUNT(*) FROM lcs_hr.hr_cod_consignments r INNER JOIN lcs_hr.hr_cod_consignments_AC_Test t ON t.CN_Number=r.CN_Number WHERE r.Arivl_Dest='00001' AND r.Cyear=2026 AND r.CMonth=3 AND (COALESCE(r.Cour_id,'')!=COALESCE(t.Cour_id,'') OR COALESCE(r.DateDif,0)!=COALESCE(t.DateDif,0) OR COALESCE(r.ComAmnt,0)!=COALESCE(t.ComAmnt,0) OR COALESCE(r.Remarks,'')!=COALESCE(t.Remarks,'')))
    UNION ALL
    SELECT 'hr_all_cod_consignment',
           (SELECT COUNT(*) FROM lcs_hr.hr_all_cod_consignment WHERE Arivl_Dest='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_all_cod_consignment_AC_Test WHERE Arivl_Dest='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_all_cod_consignment r WHERE r.Arivl_Dest='00001' AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_all_cod_consignment_AC_Test t WHERE t.CN_Number=r.CN_Number AND t.Cour_id=r.Cour_id)),
           (SELECT COUNT(*) FROM lcs_hr.hr_all_cod_consignment_AC_Test t WHERE t.Arivl_Dest='00001' AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_all_cod_consignment r WHERE r.CN_Number=t.CN_Number AND r.Cour_id=t.Cour_id)),
           (SELECT COUNT(*) FROM lcs_hr.hr_all_cod_consignment r INNER JOIN lcs_hr.hr_all_cod_consignment_AC_Test t ON t.CN_Number=r.CN_Number AND t.Cour_id=r.Cour_id WHERE r.Arivl_Dest='00001' AND r.Year=2026 AND r.Month=3 AND (COALESCE(r.STATUS,'')!=COALESCE(t.STATUS,'') OR COALESCE(r.Remarks,'')!=COALESCE(t.Remarks,'')))
    UNION ALL
    SELECT 'cod_returnshipments',
           (SELECT COUNT(*) FROM lcs_hr.cod_returnshipments WHERE Arvl_Dest='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.cod_returnshipments_AC_Test WHERE Arvl_Dest='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.cod_returnshipments r WHERE r.Arvl_Dest='00001' AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.cod_returnshipments_AC_Test t WHERE t.CourierID=r.CourierID AND t.Arvl_Dest=r.Arvl_Dest)),
           (SELECT COUNT(*) FROM lcs_hr.cod_returnshipments_AC_Test t WHERE t.Arvl_Dest='00001' AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.cod_returnshipments r WHERE r.CourierID=t.CourierID AND r.Arvl_Dest=t.Arvl_Dest)),
           (SELECT COUNT(*) FROM lcs_hr.cod_returnshipments r INNER JOIN lcs_hr.cod_returnshipments_AC_Test t ON t.CourierID=r.CourierID AND t.Arvl_Dest=r.Arvl_Dest WHERE r.Arvl_Dest='00001' AND r.Year=2026 AND r.Month=3 AND (r.DV!=t.DV OR r.AC!=t.AC OR r.PN!=t.PN OR r.RN!=t.RN OR r.NR!=t.NR))
    UNION ALL
    SELECT 'hr_codcommission',
           (SELECT COUNT(*) FROM lcs_hr.hr_codcommission WHERE City='052' AND year=2026 AND month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codcommission_AC_Test WHERE City='052' AND year=2026 AND month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codcommission r WHERE r.City='052' AND r.year=2026 AND r.month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codcommission_AC_Test t WHERE t.Cour_id=r.Cour_id AND t.City=r.City AND t.year=r.year AND t.month=r.month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codcommission_AC_Test t WHERE t.City='052' AND t.year=2026 AND t.month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codcommission r WHERE r.Cour_id=t.Cour_id AND r.City=t.City AND r.year=t.year AND r.month=t.month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codcommission r INNER JOIN lcs_hr.hr_codcommission_AC_Test t ON t.Cour_id=r.Cour_id AND t.City=r.City AND t.year=r.year AND t.month=r.month WHERE r.City='052' AND r.year=2026 AND r.month=3 AND (r.CnCount!=t.CnCount OR r.Commission!=t.Commission OR r.CODBonus!=t.CODBonus OR r.CODDeduction!=t.CODDeduction))
    UNION ALL
    SELECT 'hr_olecommission',
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommission WHERE StationId='00001' AND ComYear=2026 AND ComMonth=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommission_AC_Test WHERE StationId='00001' AND ComYear=2026 AND ComMonth=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommission r WHERE r.StationId='00001' AND r.ComYear=2026 AND r.ComMonth=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_olecommission_AC_Test t WHERE t.CourierId=r.CourierId AND t.StationId=r.StationId AND t.RateID=r.RateID AND t.ComYear=r.ComYear AND t.ComMonth=r.ComMonth)),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommission_AC_Test t WHERE t.StationId='00001' AND t.ComYear=2026 AND t.ComMonth=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_olecommission r WHERE r.CourierId=t.CourierId AND r.StationId=t.StationId AND r.RateID=t.RateID AND r.ComYear=t.ComYear AND r.ComMonth=t.ComMonth)),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommission r INNER JOIN lcs_hr.hr_olecommission_AC_Test t ON t.CourierId=r.CourierId AND t.StationId=r.StationId AND t.RateID=r.RateID AND t.ComYear=r.ComYear AND t.ComMonth=r.ComMonth WHERE r.StationId='00001' AND r.ComYear=2026 AND r.ComMonth=3 AND (r.No_Of_Shipment!=t.No_Of_Shipment OR ABS(r.Total_Weight-t.Total_Weight)>0.01))
    UNION ALL
    SELECT 'hr_olecommission DUPES',
           0,
           0,
           0,
           0,
           (SELECT COUNT(*) FROM (SELECT StationId, CourierId, RateID, ComYear, ComMonth, COUNT(*) AS cnt FROM lcs_hr.hr_olecommission_AC_Test WHERE StationId='00001' AND ComYear=2026 AND ComMonth=3 GROUP BY StationId, CourierId, RateID, ComYear, ComMonth HAVING COUNT(*) > 1) x)
    UNION ALL
    SELECT 'hr_rbi_incentive_detail',
           (SELECT COUNT(*) FROM lcs_hr.hr_rbi_incentive_detail WHERE Station_id='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_rbi_incentive_detail_AC_Test WHERE Station_id='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_rbi_incentive_detail r WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_rbi_incentive_detail_AC_Test t WHERE t.cn_number=r.cn_number AND t.Cour_Id=r.Cour_Id AND t.RateID=r.RateID)),
           (SELECT COUNT(*) FROM lcs_hr.hr_rbi_incentive_detail_AC_Test t WHERE t.Station_id='00001' AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_rbi_incentive_detail r WHERE r.cn_number=t.cn_number AND r.Cour_Id=t.Cour_Id AND r.RateID=t.RateID)),
           (SELECT COUNT(*) FROM lcs_hr.hr_rbi_incentive_detail r INNER JOIN lcs_hr.hr_rbi_incentive_detail_AC_Test t ON t.cn_number=r.cn_number AND t.Cour_Id=r.Cour_Id AND t.RateID=r.RateID WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3 AND (ABS(COALESCE(r.FinalIncentive,0)-COALESCE(t.FinalIncentive,0))>0.01 OR ABS(COALESCE(r.OldIncentive,0)-COALESCE(t.OldIncentive,0))>0.01 OR ABS(COALESCE(r.NewIncentive,0)-COALESCE(t.NewIncentive,0))>0.01))
    UNION ALL
    SELECT 'hr_olecommissionprocess',
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommissionprocess WHERE GlLocationId=217 AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommissionprocess_AC_Test WHERE GlLocationId=217 AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommissionprocess r WHERE r.GlLocationId=217 AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_olecommissionprocess_AC_Test t WHERE COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'') AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId AND t.Year=r.Year AND t.Month=r.Month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommissionprocess_AC_Test t WHERE t.GlLocationId=217 AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_olecommissionprocess r WHERE COALESCE(r.CourierID,'')=COALESCE(t.CourierID,'') AND r.RateId=t.RateId AND r.GlLocationId=t.GlLocationId AND r.Year=t.Year AND r.Month=t.Month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_olecommissionprocess r INNER JOIN lcs_hr.hr_olecommissionprocess_AC_Test t ON COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'') AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId AND t.Year=r.Year AND t.Month=r.Month WHERE r.GlLocationId=217 AND r.Year=2026 AND r.Month=3 AND ABS(r.OleCommission-t.OleCommission)>0.01)
    UNION ALL
    SELECT 'hr_codreturn_consignments',
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturn_consignments WHERE Station_id='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturn_consignments_AC_Test WHERE Station_id='00001' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturn_consignments r WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codreturn_consignments_AC_Test t WHERE t.CN_NUMBER=r.CN_NUMBER)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturn_consignments_AC_Test t WHERE t.Station_id='00001' AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codreturn_consignments r WHERE r.CN_NUMBER=t.CN_NUMBER)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturn_consignments r INNER JOIN lcs_hr.hr_codreturn_consignments_AC_Test t ON t.CN_NUMBER=r.CN_NUMBER WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3 AND (COALESCE(r.COURIER_ID,'')!=COALESCE(t.COURIER_ID,'') OR COALESCE(r.STATUS,'')!=COALESCE(t.STATUS,'')))
    UNION ALL
    SELECT 'hr_codreturncommission',
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommission WHERE StationId='00001' AND ComYear=2026 AND ComMonth=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommission_AC_Test WHERE StationId='00001' AND ComYear=2026 AND ComMonth=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommission r WHERE r.StationId='00001' AND r.ComYear=2026 AND r.ComMonth=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codreturncommission_AC_Test t WHERE t.CourierId=r.CourierId AND t.RateID=r.RateID AND t.StationId=r.StationId)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommission_AC_Test t WHERE t.StationId='00001' AND t.ComYear=2026 AND t.ComMonth=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codreturncommission r WHERE r.CourierId=t.CourierId AND r.RateID=t.RateID AND r.StationId=t.StationId)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommission r INNER JOIN lcs_hr.hr_codreturncommission_AC_Test t ON t.CourierId=r.CourierId AND t.RateID=r.RateID AND t.StationId=r.StationId WHERE r.StationId='00001' AND r.ComYear=2026 AND r.ComMonth=3 AND (r.No_Of_Shipment!=t.No_Of_Shipment OR COALESCE(r.TotalCommission,0)!=COALESCE(t.TotalCommission,0)))
    UNION ALL
    SELECT 'hr_codreturncommissionprocess',
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommissionprocess WHERE GlLocationId=217 AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommissionprocess_AC_Test WHERE GlLocationId=217 AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommissionprocess r WHERE r.GlLocationId=217 AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codreturncommissionprocess_AC_Test t WHERE COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'') AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommissionprocess_AC_Test t WHERE t.GlLocationId=217 AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_codreturncommissionprocess r WHERE COALESCE(r.CourierID,'')=COALESCE(t.CourierID,'') AND r.RateId=t.RateId AND r.GlLocationId=t.GlLocationId)),
           (SELECT COUNT(*) FROM lcs_hr.hr_codreturncommissionprocess r INNER JOIN lcs_hr.hr_codreturncommissionprocess_AC_Test t ON COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'') AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId WHERE r.GlLocationId=217 AND r.Year=2026 AND r.Month=3 AND ABS(r.OleCommission-t.OleCommission)>0.01)
    UNION ALL
    SELECT 'hr_commissionprocess',
           (SELECT COUNT(*) FROM lcs_hr.hr_commissionprocess WHERE citycode='052' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_commissionprocess_AC_Test WHERE citycode='052' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_commissionprocess r WHERE r.citycode='052' AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_commissionprocess_AC_Test t WHERE t.emp_no=r.emp_no AND COALESCE(t.Cour_id,'')=COALESCE(r.Cour_id,'') AND t.citycode=r.citycode AND t.Year=r.Year AND t.Month=r.Month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_commissionprocess_AC_Test t WHERE t.citycode='052' AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_commissionprocess r WHERE r.emp_no=t.emp_no AND COALESCE(r.Cour_id,'')=COALESCE(t.Cour_id,'') AND r.citycode=t.citycode AND r.Year=t.Year AND r.Month=t.Month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_commissionprocess r INNER JOIN lcs_hr.hr_commissionprocess_AC_Test t ON t.emp_no=r.emp_no AND COALESCE(t.Cour_id,'')=COALESCE(r.Cour_id,'') AND t.citycode=r.citycode AND t.Year=r.Year AND t.Month=r.Month WHERE r.citycode='052' AND r.Year=2026 AND r.Month=3 AND ABS((r.COD+r.OVERLAND+r.DOM_CREDIT+r.LOCAL_CREDIT)-(t.COD+t.OVERLAND+t.DOM_CREDIT+t.LOCAL_CREDIT))>0.01)
    UNION ALL
    SELECT 'hr_empcommadjdtl',
           (SELECT COUNT(*) FROM lcs_hr.hr_empcommadjdtl WHERE City_Code='052' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_empcommadjdtl_AC_Test WHERE City_Code='052' AND Year=2026 AND Month=3),
           (SELECT COUNT(*) FROM lcs_hr.hr_empcommadjdtl r WHERE r.City_Code='052' AND r.Year=2026 AND r.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_empcommadjdtl_AC_Test t WHERE t.Emp_No=r.Emp_No AND t.Adjusment_Type_id=r.Adjusment_Type_id AND t.Year=r.Year AND t.Month=r.Month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_empcommadjdtl_AC_Test t WHERE t.City_Code='052' AND t.Year=2026 AND t.Month=3 AND NOT EXISTS (SELECT 1 FROM lcs_hr.hr_empcommadjdtl r WHERE r.Emp_No=t.Emp_No AND r.Adjusment_Type_id=t.Adjusment_Type_id AND r.Year=t.Year AND r.Month=t.Month)),
           (SELECT COUNT(*) FROM lcs_hr.hr_empcommadjdtl r INNER JOIN lcs_hr.hr_empcommadjdtl_AC_Test t ON t.Emp_No=r.Emp_No AND t.Adjusment_Type_id=r.Adjusment_Type_id AND t.Year=r.Year AND t.Month=r.Month WHERE r.City_Code='052' AND r.Year=2026 AND r.Month=3 AND ABS(r.Amount-t.Amount)>0.01)
    UNION ALL
    SELECT 'hr_acknowledgment',
           (SELECT COUNT(*) FROM lcs_hr.hr_acknowledgment WHERE ScreenID IN (1,2,3) AND DATE(CreatedDate)=CURDATE()),
           (SELECT COUNT(*) FROM lcs_hr.hr_acknowledgment_AC_Test WHERE ScreenID IN (1,2,3)),
           NULL,
           NULL,
           NULL
) summary
ORDER BY table_name;

SELECT 'AMOUNTS_SUMMARY' AS section;

SELECT * FROM (
    SELECT 'Cash BaseCommission total' AS metric,
           (SELECT ROUND(SUM(BaseCommission),2) FROM lcs_hr.hr_cash_consignments WHERE Station_id='00001' AND DATE(billing_date) BETWEEN '2026-02-21' AND '2026-03-20') AS real_value,
           (SELECT ROUND(SUM(BaseCommission),2) FROM lcs_hr.hr_cash_consignments_AC_Test WHERE Station_id='00001' AND DATE(billing_date) BETWEEN '2026-02-21' AND '2026-03-20') AS test_value
    UNION ALL
    SELECT 'Cash VASCommission total',
           (SELECT ROUND(SUM(VASCommission),2) FROM lcs_hr.hr_cash_consignments WHERE Station_id='00001' AND DATE(billing_date) BETWEEN '2026-02-21' AND '2026-03-20'),
           (SELECT ROUND(SUM(VASCommission),2) FROM lcs_hr.hr_cash_consignments_AC_Test WHERE Station_id='00001' AND DATE(billing_date) BETWEEN '2026-02-21' AND '2026-03-20')
    UNION ALL
    SELECT 'COD Commission total',
           (SELECT ROUND(SUM(Commission),2) FROM lcs_hr.hr_codcommission WHERE City='052' AND year=2026 AND month=3),
           (SELECT ROUND(SUM(Commission),2) FROM lcs_hr.hr_codcommission_AC_Test WHERE City='052' AND year=2026 AND month=3)
    UNION ALL
    SELECT 'OLE Commission (process) total',
           (SELECT ROUND(SUM(OleCommission),2) FROM lcs_hr.hr_olecommissionprocess WHERE GlLocationId=217 AND Year=2026 AND Month=3),
           (SELECT ROUND(SUM(OleCommission),2) FROM lcs_hr.hr_olecommissionprocess_AC_Test WHERE GlLocationId=217 AND Year=2026 AND Month=3)
    UNION ALL
    SELECT 'OVERLAND in CommProcess',
           (SELECT ROUND(SUM(OVERLAND),2) FROM lcs_hr.hr_commissionprocess WHERE citycode='052' AND Year=2026 AND Month=3),
           (SELECT ROUND(SUM(OVERLAND),2) FROM lcs_hr.hr_commissionprocess_AC_Test WHERE citycode='052' AND Year=2026 AND Month=3)
    UNION ALL
    SELECT 'COD in CommProcess',
           (SELECT ROUND(SUM(COD),2) FROM lcs_hr.hr_commissionprocess WHERE citycode='052' AND Year=2026 AND Month=3),
           (SELECT ROUND(SUM(COD),2) FROM lcs_hr.hr_commissionprocess_AC_Test WHERE citycode='052' AND Year=2026 AND Month=3)
    UNION ALL
    SELECT 'RBI FinalIncentive total',
           (SELECT ROUND(SUM(FinalIncentive),2) FROM lcs_hr.hr_rbi_incentive_detail WHERE Station_id='00001' AND Year=2026 AND Month=3),
           (SELECT ROUND(SUM(FinalIncentive),2) FROM lcs_hr.hr_rbi_incentive_detail_AC_Test WHERE Station_id='00001' AND Year=2026 AND Month=3)
    UNION ALL
    SELECT 'Adjustments total',
           (SELECT ROUND(SUM(Amount),2) FROM lcs_hr.hr_empcommadjdtl WHERE City_Code='052' AND Year=2026 AND Month=3),
           (SELECT ROUND(SUM(Amount),2) FROM lcs_hr.hr_empcommadjdtl_AC_Test WHERE City_Code='052' AND Year=2026 AND Month=3)
) amounts;

SELECT 'ACK_TEST_BREAKDOWN' AS section;
SELECT ScreenID, COUNT(*) AS rows, MIN(CreatedDate) AS first_entry, MAX(CreatedDate) AS last_entry
FROM lcs_hr.hr_acknowledgment_AC_Test
WHERE ScreenID IN (1,2,3)
GROUP BY ScreenID
ORDER BY ScreenID;

SELECT 'ACK_REAL_TODAY_BREAKDOWN' AS section;
SELECT ScreenID, COUNT(*) AS rows, MIN(CreatedDate) AS first_entry, MAX(CreatedDate) AS last_entry
FROM lcs_hr.hr_acknowledgment
WHERE ScreenID IN (1,2,3)
  AND DATE(CreatedDate)=CURDATE()
GROUP BY ScreenID
ORDER BY ScreenID;

SELECT 'CODRETURN_COLUMNS' AS section;
SHOW COLUMNS FROM lcs_hr.hr_codreturn_consignments;