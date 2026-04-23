SELECT 'REAL' src, emp_no, Cour_id, ROUND(CEB_Upto_2KG_Exis,2), ROUND(CEB_Upto_2KG_New,2), ROUND(CEB_Above_2Kg_Exis,2), ROUND(CEB_Above_2Kg_New,2), ROUND(ECON_Credit_Booking_Exis,2), ROUND(ECON_Credit_Booking_New,2), ROUND(OLE_CORP_Booking_Exis,2), ROUND(OLE_CORP_Booking_New,2), ROUND(Project_Local_Exis,2), ROUND(Project_Local_New,2), ROUND(Project_Domestic_Exis,2), ROUND(Project_Domestic_New,2)
FROM hr_commissionprocess WHERE citycode='052' AND Year=2026 AND Month=3 AND emp_no IN ('00000000006582','00000000020488','00000000037882','00000000048509','00000000051520')
UNION ALL
SELECT 'TEST' src, emp_no, Cour_id, ROUND(CEB_Upto_2KG_Exis,2), ROUND(CEB_Upto_2KG_New,2), ROUND(CEB_Above_2Kg_Exis,2), ROUND(CEB_Above_2Kg_New,2), ROUND(ECON_Credit_Booking_Exis,2), ROUND(ECON_Credit_Booking_New,2), ROUND(OLE_CORP_Booking_Exis,2), ROUND(OLE_CORP_Booking_New,2), ROUND(Project_Local_Exis,2), ROUND(Project_Local_New,2), ROUND(Project_Domestic_Exis,2), ROUND(Project_Domestic_New,2)
FROM hr_commissionprocess_AC_Test WHERE citycode='052' AND Year=2026 AND Month=3 AND emp_no IN ('00000000006582','00000000020488','00000000037882','00000000048509','00000000051520')
ORDER BY src, emp_no, Cour_id;
