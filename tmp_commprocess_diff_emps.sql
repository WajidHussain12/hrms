SELECT 'REAL_ONLY' src, r.emp_no, r.Cour_id
FROM hr_commissionprocess r
WHERE r.citycode='052' AND r.Year=2026 AND r.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM hr_commissionprocess_AC_Test t
    WHERE t.emp_no=r.emp_no AND COALESCE(t.Cour_id,'')=COALESCE(r.Cour_id,'') AND t.citycode=r.citycode AND t.Year=r.Year AND t.Month=r.Month
  )
LIMIT 10;
SELECT 'TEST_ONLY' src, t.emp_no, t.Cour_id
FROM hr_commissionprocess_AC_Test t
WHERE t.citycode='052' AND t.Year=2026 AND t.Month=3
  AND NOT EXISTS (
    SELECT 1 FROM hr_commissionprocess r
    WHERE r.emp_no=t.emp_no AND COALESCE(r.Cour_id,'')=COALESCE(t.Cour_id,'') AND r.citycode=t.citycode AND r.Year=t.Year AND r.Month=t.Month
  )
LIMIT 10;
