----viability, locations and seed quantities

USE [GGCE_GeRRI]
GO
--select distinct accession_id 
--from
--(
SELECT   -- i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number,
 i.inventory_number,
i.storage_location_part1	
,i.storage_location_part2	
,i.storage_location_part3	
,i.storage_location_part4
,i.quantity_on_hand

		,	i.inventory_id
		,	tg.genus_name
		, ts.species_name
		,   iv.percent_viable
		, tested_date
		--,	ts.species_name
		--,  ts.subvariety_name
		--,  ts.variety_name
		
FROM [dbo].[inventory] i Left JOIN [dbo].[inventory_viability] iv 
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
WHERE Genus_name IN ('Sorghum') and inventory_number not like '%*%'



