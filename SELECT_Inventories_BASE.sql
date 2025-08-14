SELECT [barcode] 
,[inventory_id]
,ts.species_name
,tg.genus_name
      ,[inventory_number_part1]
      ,[inventory_number_part2]
      ,[inventory_number_part3]
      --,[form_type_code]
      --,[inventory_maint_policy_id]
      --,[is_distributable]
      --,[storage_location_part1]
      --,[storage_location_part2]
      --,[storage_location_part3]
      --,[storage_location_part4]
      --,[latitude]
      --,[longitude]
      --,[is_available]
      --,[web_availability_note]
      --,[availability_status_code]
      --,[availability_status_note]
      --,[availability_start_date]
      --,[availability_end_date]
      --,[quantity_on_hand]
      --,[quantity_on_hand_unit_code]
      --,[is_auto_deducted]
      --,[distribution_default_form_code]
      --,[distribution_default_quantity]
      --,[distribution_unit_code]
      --,[distribution_critical_quantity]
      --,[regeneration_critical_quantity]
      --,[pathogen_status_code]
      ,i.[accession_id]
      ,[parent_inventory_id]
      ,[backup_inventory_id]
      ,[rootstock]
      ,[hundred_seed_weight]
      ,[pollination_method_code]
      ,[pollination_vector_code]
      ,[preservation_method_id]
      ,[regeneration_method_id]
      ,[plant_sex_code]
      ,[propagation_date]
      ,[propagation_date_code]
      --,[note]
      --,[created_date]
      --,[created_by]
      ,i.[modified_date]
      ,i.[modified_by]
      --,[owned_date]
      --,[owned_by]
      --,[site_id]
      ,[generation]
      ,[inventory_number]
      ,[barcode]
      ,[container_type_code]
      ,[distribution_rank]
      
      ,[production_location_geography_id]
      ,[availability_reason_code]
  FROM [GGCE_GeRRI].[dbo].[inventory] i INNER JOIN accession a
  ON i.accession_id = a.accession_id INNER JOIN taxonomy_species ts
  ON ts.taxonomy_species_id =a.taxonomy_species_id INNER JOIN taxonomy_genus tg
  ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
  -- WHERE i.[barcode] IS Not Null
  WHERE inventory_number not like '%**'
  order by 1
  
select top 5 * from taxonomy_genus
select top 5 * from taxonomy_species
select top 5 * from accession


