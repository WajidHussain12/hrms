SELECT 'billing_details' src, cn_no, courier, amount, shipment_id, billing_type, createdon FROM lcs_billing.billing_details WHERE cn_no IN ('AB0553499758','AB0581595441','AB0999698985')
UNION ALL
SELECT 'billing_details_hist', cn_no, courier, amount, shipment_id, billing_type, createdon FROM lcs_billing.billing_details_hist WHERE cn_no IN ('AB0553499758','AB0581595441','AB0999698985')
ORDER BY cn_no, src;
