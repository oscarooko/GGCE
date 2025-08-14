
SELECT Genus_Name, count(distinct accession_number) As Count_Cell_1
FROM(
SELECT    i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number
		, a.accession_number
		,   iv.tested_date
		,	YEAR(iv.tested_date) AS Year_Tested
		,	i.inventory_id
		, i.quantity_on_hand
		, i.storage_location_part1 AS Cell_Number
		,	tg.genus_name
		,   iv.percent_viable
		,	ts.species_name
		,  ts.subvariety_name
		,  ts.variety_name
		
FROM [dbo].[inventory_viability] iv INNER JOIN [dbo].[inventory] i
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id INNER JOIN [dbo].[order_request_item] o
ON o.inventory_id =i.inventory_id INNER JOIN  [dbo].[order_request] ori
ON o.order_request_id = ori.order_request_id
WHERE Year(tested_date) = 2024 --= '2023-07-01'  AND tested_date <='2024-06-30'
-- AND YEAR(tested_date) = 2024
 AND Genus_name  IN ('Sorghum','vigna unguiculata','vigna radiat','pennisetum','eleusine','cajanus')
 AND 	i.storage_location_part1 = '1'
 AND i.quantity_on_hand >=500
 --AND  iv.percent_viable >=85
 ) L
 Group By Genus_Name

select a.accession_number, i.inventory_number,tg.genus_name
 from [dbo].[order_request_item] o inner join inventory i
ON o.inventory_id =i.inventory_id inner join [dbo].[order_request] ori
ON o.order_request_id = ori.order_request_id inner join accession a
ON a.accession_number =i.inventory_number INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
where YEAR(ori.ordered_date) = 2024  AND ori.completed_date IS NOT NULL
 AND Genus_name  IN ('Sorghum','vigna unguiculata','vigna radiat','pennisetum','eleusine','cajanus')






 SELECT Genus_Name, count(Genus_name) As Count_Cell_2
FROM(
SELECT    i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number
		,   iv.tested_date
		,	YEAR(iv.tested_date) AS Year_Tested
		,	i.inventory_id
		, i.quantity_on_hand
		, i.storage_location_part1 AS Cell_Number
		,	tg.genus_name
		,   iv.percent_viable
		,	ts.species_name
		,  ts.subvariety_name
		,  ts.variety_name
		
FROM [dbo].[inventory_viability] iv INNER JOIN [dbo].[inventory] i
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
WHERE Year(tested_date) = 2024 --= '2023-07-01'  AND tested_date <='2024-06-30'
-- AND YEAR(tested_date) = 2024
 AND Genus_name  IN ('Sorghum','vigna unguiculata','vigna radiat','pennisetum','eleusine','cajanus')
 AND 	i.storage_location_part1 = '2'
  AND i.quantity_on_hand >=500
   --AND  iv.percent_viable >=85
 ) L
 Group By Genus_Name

 --vigna unguiculata, vigna radiata
 
 SELECT Name, count(name) As Count_Cell_1
FROM(
SELECT    i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number
		,   iv.tested_date
		,	YEAR(iv.tested_date) AS Year_Tested
		,	i.inventory_id
		, i.quantity_on_hand
		, i.storage_location_part1 AS Cell_Number
		,	tg.genus_name
		,   iv.percent_viable
		,	ts.name
		,  ts.subvariety_name
		,  ts.variety_name
		
FROM [dbo].[inventory_viability] iv INNER JOIN [dbo].[inventory] i
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
WHERE Year(tested_date) = 2024 --= '2023-07-01'  AND tested_date <='2024-06-30'
-- AND YEAR(tested_date) = 2024
 AND ts.name  IN ('vigna unguiculata','vigna radiat')
 AND 	i.storage_location_part1 = '1'
  AND i.quantity_on_hand >=500
   --AND  iv.percent_viable >=85
 ) L
 Group By Name

 SELECT Name, count(name) As Count_Cell_2
FROM(
SELECT    i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number
		,   iv.tested_date
		,	YEAR(iv.tested_date) AS Year_Tested
		,	i.inventory_id
		, i.quantity_on_hand
		, i.storage_location_part1 AS Cell_Number
		,	tg.genus_name
		,   iv.percent_viable
		,	ts.name
		,  ts.subvariety_name
		,  ts.variety_name
		
FROM [dbo].[inventory_viability] iv INNER JOIN [dbo].[inventory] i
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
WHERE Year(tested_date) = 2024 --= '2023-07-01'  AND tested_date <='2024-06-30'
-- AND YEAR(tested_date) = 2024
 AND ts.name  IN ('vigna unguiculata','vigna radiat')
 AND 	i.storage_location_part1 = '2'
  AND i.quantity_on_hand >=500
   --AND  iv.percent_viable >=85
 ) L
 Group By Name


 SELECT Storage_location_part1 AS Cell, count(inventory_number_part1) AS InventoryCount
 FROM
 (
 select Storage_location_part1,inventory_number_part1  from 
 inventory i inner join inventory_viability iv  
 ON i.inventory_id = iv.inventory_id
 WHERE quantity_on_hand >=600 AND percent_viable is  null
 ) L
 GROUP BY Storage_location_part1


 select top 5 * from inventory_viability