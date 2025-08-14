SELECT top 5 accession_id, i.availability_start_date,* 
FROM  Inventory i
WHERE i.inventory_number not like '%*' AND i.availability_start_date is null

-- If null,the availability_start_date should be 4 months after accession was introduced to genebank

-- Initial Received Date is null but  inventory_number_part3 not like '%A%'

SELECT  i.availability_start_date,a.accession_id, a.initial_received_date,  DATEADD(MONTH, 4, a.initial_received_date) AS received_plus_4_months, *
FROM accession a inner join  inventory i on i.accession_id =a.accession_id
WHERE i.inventory_number not like '%*' AND i.availability_start_date is null and inventory_number_part3 not like '%A%'


