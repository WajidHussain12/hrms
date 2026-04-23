SELECT CN_NUMBER, shipment_type_id, weight/1000 AS kg, total_amount, station_id, dest_city_id, client_id
FROM lcs_hr.hr_ole_data_AC_Test
WHERE CN_NUMBER='AB0722941369';
