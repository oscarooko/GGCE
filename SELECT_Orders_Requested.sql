select *  from [dbo].[order_request] where YEAR(ordered_date) = 2024  AND completed_date IS NOT NULL

select a.accession_id
-- , ordered_date
, i.inventory_number
, tg.genus_name
, ori.intended_use_code
from [dbo].[order_request] ori inner join [dbo].[order_request_item] o 
ON ori.order_request_id = o.order_request_id inner join inventory i
ON i.inventory_id = o.inventory_id inner join accession a
ON a.accession_id = i.accession_id 
 INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
where YEAR(ori.ordered_date) = 2024  AND ori.completed_date IS NOT NULL AND i.inventory_number NOT LIKE '%*%'



select top 5 * from [dbo].[order_request] 
select top 5 * from  [dbo].[order_request_item] 
select top 5 * from [dbo].[order_request_action]





select top 5 * from accession
select top 5 * from inventory

select * 
from [dbo].[order_request_item] o inner join inventory i
ON o.inventory_id =i.inventory_id inner join [dbo].[order_request] ori
ON o.order_request_id = ori.order_request_id inner join accession a
ON a.accession_number =i.inventory_number 
where YEAR(ori.ordered_date) = 2024  AND ori.completed_date IS NOT NULL






