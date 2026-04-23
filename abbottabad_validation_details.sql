SELECT 'CASH_MISMATCH_SAMPLE' AS section;
SELECT r.cn_number,
       r.cour_id AS real_cour, t.cour_id AS test_cour,
       r.BaseCommission AS real_base, t.BaseCommission AS test_base,
       r.VASCommission AS real_vas, t.VASCommission AS test_vas,
       r.MTDCommission AS real_mtd, t.MTDCommission AS test_mtd,
       r.InsuranceCommission AS real_ins, t.InsuranceCommission AS test_ins,
       r.Gross_Amount AS real_gross, t.Gross_Amount AS test_gross,
       r.Billing_Type AS real_btype, t.Billing_Type AS test_btype,
       r.Shipment_id AS real_ship, t.Shipment_id AS test_ship
FROM lcs_hr.hr_cash_consignments r
INNER JOIN lcs_hr.hr_cash_consignments_AC_Test t
  ON t.cn_number = r.cn_number AND t.Station_id = r.Station_id
WHERE r.Station_id='00001'
  AND DATE(r.billing_date) BETWEEN '2026-02-21' AND '2026-03-20'
  AND (
    COALESCE(r.cour_id,'') != COALESCE(t.cour_id,'') OR
    COALESCE(r.BaseCommission,0) != COALESCE(t.BaseCommission,0) OR
    COALESCE(r.VASCommission,0) != COALESCE(t.VASCommission,0) OR
    COALESCE(r.MTDCommission,0) != COALESCE(t.MTDCommission,0) OR
    COALESCE(r.InsuranceCommission,0) != COALESCE(t.InsuranceCommission,0) OR
    COALESCE(r.Gross_Amount,0) != COALESCE(t.Gross_Amount,0) OR
    COALESCE(r.Billing_Type,'') != COALESCE(t.Billing_Type,'')
  )
ORDER BY r.cn_number
LIMIT 10;

SELECT 'VAS_TEST_ONLY_SAMPLE' AS section;
SELECT t.cn_number, t.cour_id, t.Delivery_Date, t.RateID, t.Final_Incentive,
       'IN_TEST_NOT_IN_REAL' AS status
FROM lcs_hr.hr_vas_incentive_detail_AC_Test t
WHERE t.Station_id='00001'
  AND t.Delivery_Date BETWEEN '2026-02-21' AND '2026-03-20'
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_vas_incentive_detail r
    WHERE r.cn_number = t.cn_number
      AND r.Station_id = t.Station_id
      AND r.RateID = t.RateID
  )
LIMIT 10;

SELECT 'COD_RETURNSHIPMENTS_MISMATCH_SAMPLE' AS section;
SELECT r.CourierID,
       r.DV AS real_dv, t.DV AS test_dv,
       r.AC AS real_ac, t.AC AS test_ac,
       r.PN AS real_pn, t.PN AS test_pn,
       r.RN AS real_rn, t.RN AS test_rn,
       r.NR AS real_nr, t.NR AS test_nr
FROM lcs_hr.cod_returnshipments r
INNER JOIN lcs_hr.cod_returnshipments_AC_Test t
  ON t.CourierID = r.CourierID AND t.Arvl_Dest = r.Arvl_Dest
WHERE r.Arvl_Dest='00001'
  AND r.Year=2026 AND r.Month=3
  AND (r.DV!=t.DV OR r.AC!=t.AC OR r.PN!=t.PN OR r.RN!=t.RN OR r.NR!=t.NR)
LIMIT 10;

SELECT 'ALL_COD_REAL_ONLY_SAMPLE' AS section;
SELECT r.CN_Number, r.Cour_id, r.STATUS, r.Cour_Date, r.Remarks,
       'IN_REAL_NOT_IN_TEST' AS status
FROM lcs_hr.hr_all_cod_consignment r
WHERE r.Arivl_Dest='00001'
  AND r.YEAR=2026 AND r.MONTH=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_all_cod_consignment_AC_Test t
    WHERE t.CN_Number = r.CN_Number AND t.Cour_id = r.Cour_id
  )
LIMIT 10;

SELECT 'ALL_COD_MISMATCH_SAMPLE' AS section;
SELECT r.CN_Number, r.Cour_id,
       r.STATUS AS real_status, t.STATUS AS test_status,
       COALESCE(r.Remarks,'') AS real_rem, COALESCE(t.Remarks,'') AS test_rem
FROM lcs_hr.hr_all_cod_consignment r
INNER JOIN lcs_hr.hr_all_cod_consignment_AC_Test t
  ON t.CN_Number = r.CN_Number AND t.Cour_id = r.Cour_id
WHERE r.Arivl_Dest='00001'
  AND r.YEAR=2026 AND r.MONTH=3
  AND (COALESCE(r.STATUS,'') != COALESCE(t.STATUS,'') OR COALESCE(r.Remarks,'') != COALESCE(t.Remarks,''))
LIMIT 10;

SELECT 'CODCOMMISSION_MISMATCH_SAMPLE' AS section;
SELECT r.Cour_id,
       r.CnCount AS real_cn, t.CnCount AS test_cn,
       r.Commission AS real_com, t.Commission AS test_com,
       r.CODBonus AS real_bonus, t.CODBonus AS test_bonus,
       r.CODDeduction AS real_ded, t.CODDeduction AS test_ded,
       ROUND(r.Commission-t.Commission,2) AS com_diff
FROM lcs_hr.hr_codcommission r
INNER JOIN lcs_hr.hr_codcommission_AC_Test t
  ON t.Cour_id=r.Cour_id AND t.City=r.City AND t.year=r.year AND t.month=r.month
WHERE r.City='052' AND r.year=2026 AND r.month=3
  AND (r.CnCount!=t.CnCount OR r.Commission!=t.Commission OR r.CODBonus!=t.CODBonus OR r.CODDeduction!=t.CODDeduction)
ORDER BY ABS(r.Commission-t.Commission) DESC
LIMIT 10;

SELECT 'CODRETURNCONSIGNMENTS_TEST_ONLY_SAMPLE' AS section;
SELECT t.CN_NUMBER, t.COURIER_ID, 'IN_TEST_NOT_IN_REAL' AS status
FROM lcs_hr.hr_codreturn_consignments_AC_Test t
WHERE t.Station_id='00001'
  AND t.Year=2026 AND t.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_codreturn_consignments r
    WHERE r.CN_NUMBER=t.CN_NUMBER
  )
LIMIT 10;

SELECT 'CODRETURNCOMMISSION_MISMATCH_SAMPLE' AS section;
SELECT r.CourierId, r.RateID,
       r.No_Of_Shipment AS real_ship, t.No_Of_Shipment AS test_ship,
       r.TotalCommission AS real_com, t.TotalCommission AS test_com
FROM lcs_hr.hr_codreturncommission r
INNER JOIN lcs_hr.hr_codreturncommission_AC_Test t
  ON t.CourierId=r.CourierId AND t.RateID=r.RateID AND t.StationId=r.StationId
WHERE r.StationId='00001'
  AND r.ComYear=2026 AND r.ComMonth=3
  AND (r.No_Of_Shipment!=t.No_Of_Shipment OR COALESCE(r.TotalCommission,0)!=COALESCE(t.TotalCommission,0))
LIMIT 10;

SELECT 'CODRETURNCOMMISSIONPROCESS_MISMATCH_SAMPLE' AS section;
SELECT r.CourierID, r.RateId,
       ROUND(r.OleCommission,2) AS real_com,
       ROUND(t.OleCommission,2) AS test_com,
       ROUND(r.OleCommission-t.OleCommission,2) AS diff
FROM lcs_hr.hr_codreturncommissionprocess r
INNER JOIN lcs_hr.hr_codreturncommissionprocess_AC_Test t
  ON COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'')
  AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId
WHERE r.GlLocationId=217
  AND r.Year=2026 AND r.Month=3
  AND ABS(r.OleCommission-t.OleCommission)>0.01
LIMIT 10;

SELECT 'COMMISSIONPROCESS_REAL_ONLY_SAMPLE' AS section;
SELECT r.emp_no, r.Cour_id, ROUND(r.COD,2) AS cod, ROUND(r.OVERLAND,2) AS ole,
       'IN_REAL_NOT_IN_TEST' AS status
FROM lcs_hr.hr_commissionprocess r
WHERE r.citycode='052'
  AND r.Year=2026 AND r.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_commissionprocess_AC_Test t
    WHERE t.emp_no=r.emp_no
      AND COALESCE(t.Cour_id,'')=COALESCE(r.Cour_id,'')
      AND t.citycode=r.citycode
      AND t.Year=r.Year AND t.Month=r.Month
  )
LIMIT 10;

SELECT 'COMMISSIONPROCESS_TEST_ONLY_SAMPLE' AS section;
SELECT t.emp_no, t.Cour_id, ROUND(t.COD,2) AS cod, ROUND(t.OVERLAND,2) AS ole,
       'IN_TEST_NOT_IN_REAL' AS status
FROM lcs_hr.hr_commissionprocess_AC_Test t
WHERE t.citycode='052'
  AND t.Year=2026 AND t.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_commissionprocess r
    WHERE r.emp_no=t.emp_no
      AND COALESCE(r.Cour_id,'')=COALESCE(t.Cour_id,'')
      AND r.citycode=t.citycode
      AND r.Year=t.Year AND r.Month=t.Month
  )
LIMIT 10;

SELECT 'EMPCOMMADJ_REAL_ONLY_SAMPLE' AS section;
SELECT r.Emp_No, r.Amount, r.Adjusment_Type_id, 'IN_REAL_NOT_IN_TEST' AS status
FROM lcs_hr.hr_empcommadjdtl r
WHERE r.City_Code='052' AND r.Year=2026 AND r.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_empcommadjdtl_AC_Test t
    WHERE t.Emp_No=r.Emp_No AND t.Adjusment_Type_id=r.Adjusment_Type_id
      AND t.Year=r.Year AND t.Month=r.Month
  )
LIMIT 10;

SELECT 'EMPCOMMADJ_TEST_ONLY_SAMPLE' AS section;
SELECT t.Emp_No, t.Amount, t.Adjusment_Type_id, 'IN_TEST_NOT_IN_REAL' AS status
FROM lcs_hr.hr_empcommadjdtl_AC_Test t
WHERE t.City_Code='052' AND t.Year=2026 AND t.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_empcommadjdtl r
    WHERE r.Emp_No=t.Emp_No AND r.Adjusment_Type_id=t.Adjusment_Type_id
      AND r.Year=t.Year AND r.Month=t.Month
  )
LIMIT 10;

SELECT 'EMPCOMMADJ_MISMATCH_SAMPLE' AS section;
SELECT r.Emp_No, r.Adjusment_Type_id,
       ROUND(r.Amount,2) AS real_amt, ROUND(t.Amount,2) AS test_amt,
       ROUND(r.Amount-t.Amount,2) AS diff
FROM lcs_hr.hr_empcommadjdtl r
INNER JOIN lcs_hr.hr_empcommadjdtl_AC_Test t
  ON t.Emp_No=r.Emp_No AND t.Adjusment_Type_id=r.Adjusment_Type_id
  AND t.Year=r.Year AND t.Month=r.Month
WHERE r.City_Code='052' AND r.Year=2026 AND r.Month=3
  AND ABS(r.Amount-t.Amount)>0.01
LIMIT 10;

SELECT 'OLE_REAL_ONLY_SAMPLE' AS section;
SELECT r.CourierId, r.RateID, r.No_Of_Shipment, r.Total_Weight,
       'IN_REAL_NOT_IN_TEST' AS status
FROM lcs_hr.hr_olecommission r
WHERE r.StationId='00001' AND r.ComYear=2026 AND r.ComMonth=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_olecommission_AC_Test t
    WHERE t.CourierId=r.CourierId AND t.StationId=r.StationId
      AND t.RateID=r.RateID AND t.ComYear=r.ComYear AND t.ComMonth=r.ComMonth
  )
LIMIT 10;

SELECT 'OLE_TEST_ONLY_SAMPLE' AS section;
SELECT t.CourierId, t.RateID, t.No_Of_Shipment, t.Total_Weight,
       'IN_TEST_NOT_IN_REAL' AS status
FROM lcs_hr.hr_olecommission_AC_Test t
WHERE t.StationId='00001' AND t.ComYear=2026 AND t.ComMonth=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_olecommission r
    WHERE r.CourierId=t.CourierId AND r.StationId=t.StationId
      AND r.RateID=t.RateID AND r.ComYear=t.ComYear AND r.ComMonth=t.ComMonth
  )
LIMIT 10;

SELECT 'OLE_MISMATCH_SAMPLE' AS section;
SELECT r.CourierId, r.RateID,
       r.No_Of_Shipment AS real_ship, t.No_Of_Shipment AS test_ship,
       ROUND(r.Total_Weight,2) AS real_wt, ROUND(t.Total_Weight,2) AS test_wt
FROM lcs_hr.hr_olecommission r
INNER JOIN lcs_hr.hr_olecommission_AC_Test t
  ON t.CourierId=r.CourierId AND t.StationId=r.StationId
  AND t.RateID=r.RateID AND t.ComYear=r.ComYear AND t.ComMonth=r.ComMonth
WHERE r.StationId='00001' AND r.ComYear=2026 AND r.ComMonth=3
  AND (r.No_Of_Shipment!=t.No_Of_Shipment OR ABS(r.Total_Weight-t.Total_Weight)>0.01)
LIMIT 10;

SELECT 'OLEPROCESS_REAL_ONLY_SAMPLE' AS section;
SELECT r.CourierID, r.RateId, ROUND(r.OleCommission,2) AS commission,
       'IN_REAL_NOT_IN_TEST' AS status
FROM lcs_hr.hr_olecommissionprocess r
WHERE r.GlLocationId=217 AND r.Year=2026 AND r.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_olecommissionprocess_AC_Test t
    WHERE COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'')
      AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId
      AND t.Year=r.Year AND t.Month=r.Month
  )
LIMIT 10;

SELECT 'OLEPROCESS_TEST_ONLY_SAMPLE' AS section;
SELECT t.CourierID, t.RateId, ROUND(t.OleCommission,2) AS commission,
       'IN_TEST_NOT_IN_REAL' AS status
FROM lcs_hr.hr_olecommissionprocess_AC_Test t
WHERE t.GlLocationId=217 AND t.Year=2026 AND t.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM lcs_hr.hr_olecommissionprocess r
    WHERE COALESCE(r.CourierID,'')=COALESCE(t.CourierID,'')
      AND r.RateId=t.RateId AND r.GlLocationId=t.GlLocationId
      AND r.Year=t.Year AND r.Month=t.Month
  )
LIMIT 10;

SELECT 'OLEPROCESS_MISMATCH_SAMPLE' AS section;
SELECT r.CourierID, r.RateId,
       ROUND(r.OleCommission,2) AS real_com,
       ROUND(t.OleCommission,2) AS test_com,
       ROUND(r.OleCommission-t.OleCommission,2) AS diff
FROM lcs_hr.hr_olecommissionprocess r
INNER JOIN lcs_hr.hr_olecommissionprocess_AC_Test t
  ON COALESCE(t.CourierID,'')=COALESCE(r.CourierID,'')
  AND t.RateId=r.RateId AND t.GlLocationId=r.GlLocationId
  AND t.Year=r.Year AND t.Month=r.Month
WHERE r.GlLocationId=217 AND r.Year=2026 AND r.Month=3
  AND ABS(r.OleCommission-t.OleCommission)>0.01
LIMIT 10;

SELECT 'RBI_MISMATCH_SAMPLE' AS section;
SELECT r.cn_number, r.Cour_Id, r.RateID,
       r.FinalIncentive AS real_fi, t.FinalIncentive AS test_fi,
       r.OldIncentive AS real_old, t.OldIncentive AS test_old,
       r.NewIncentive AS real_new, t.NewIncentive AS test_new,
       ROUND(r.FinalIncentive-t.FinalIncentive,2) AS diff
FROM lcs_hr.hr_rbi_incentive_detail r
INNER JOIN lcs_hr.hr_rbi_incentive_detail_AC_Test t
  ON t.cn_number=r.cn_number AND t.Cour_Id=r.Cour_Id AND t.RateID=r.RateID
WHERE r.Station_id='00001' AND r.Year=2026 AND r.Month=3
  AND (
    ABS(COALESCE(r.FinalIncentive,0)-COALESCE(t.FinalIncentive,0))>0.01 OR
    ABS(COALESCE(r.OldIncentive,0)-COALESCE(t.OldIncentive,0))>0.01 OR
    ABS(COALESCE(r.NewIncentive,0)-COALESCE(t.NewIncentive,0))>0.01
  )
ORDER BY ABS(r.FinalIncentive-t.FinalIncentive) DESC
LIMIT 10;