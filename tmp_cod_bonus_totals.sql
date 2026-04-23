SELECT 'REAL' src, ROUND(SUM(Commission),2), ROUND(SUM(CODBonus),2), ROUND(SUM(CODDeduction),2)
FROM hr_codcommission WHERE City='052' AND Year=2026 AND Month=3
UNION ALL
SELECT 'TEST', ROUND(SUM(Commission),2), ROUND(SUM(CODBonus),2), ROUND(SUM(CODDeduction),2)
FROM hr_codcommission_AC_Test WHERE City='052' AND Year=2026 AND Month=3;
