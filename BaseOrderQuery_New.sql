USE [GGCE_GeRRI]
GO

/****** Object:  View [dbo].[PPData]    Script Date: 12/8/2026 10:38:49 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER VIEW [dbo].[PPData] AS  -- 173,569 rows
(
SELECT DISTINCT
a.accession_number , a.doi, a.status_code, a.mls_status, a.life_form_code, a.improvement_status_code, a.collection_code,a.initial_received_date
,i.inventory_number,i.storage_location_part1,i.storage_location_part2,i.storage_location_part3,i.storage_location_part4, i.quantity_on_hand
, iv.percent_viable, iv.tested_date, YEAR(iv.tested_date) YearTested, iv.percent_normal, iv.total_tested_count
,tg.taxonomy_genus_id, tg.Genus_name, tg.subgenus_name, tg.genus_authority
, ts.species_name, ts.subspecies_name, ts.species_authority, ts.variety_name
, s.site_short_name, s.site_long_name, s.fao_institute_number
--,mls_status,initial_received_date, improvement_status_code
, so.latitude, so.longitude, so.elevation_meters, so.collector_verbatim_locality
is_backed_up --,/* a.[status],*/ -- YEAR(ia.tested_date) AS Year_Tested, ia.tested_date
, ivr.[name] as viabilityRuleName, ivr.seeds_per_replicate, ivr.number_of_replicates, ivr.requirements
, year(orr.completed_date) as Order_Completed_Year
, ori.status_code as Shipping_Status

FROM [dbo].[inventory] i Left JOIN [dbo].[inventory_viability] iv 
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id  LEFT JOIN site s
ON i.site_id = s.site_id LEFT JOIN accession_source so
ON a.accession_id = so.accession_id LEFT JOIN [dbo].[inventory_viability_rule_map] ivrm
ON ts.taxonomy_species_id = ivrm.taxonomy_species_id LEFT JOIN [dbo].[inventory_viability_rule] ivr
ON ivr.inventory_viability_rule_id = ivrm.inventory_viability_rule_id 
left join  order_request_item ori
  ON ori.inventory_id = i.inventory_id left join order_request orr 
  ON orr.order_request_id = ori.order_request_id 

--WHERE i.inventory_number not like '%*%' 
 
)
GO


