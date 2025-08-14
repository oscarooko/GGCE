----viability, locations and seed quantities

USE [GGCE_GeRRI]
GO
--select distinct accession_id 
--from
--(

IF OBJECT_ID('tempdb..#CropListFinal2') IS NOT NULL
    DROP TABLE #CropListFinal2;


IF OBJECT_ID('tempdb..#CropListFinal') IS NOT NULL
    DROP TABLE #CropListFinal;

IF OBJECT_ID('tempdb..#CropList') IS NOT NULL
    DROP TABLE #CropList;

IF OBJECT_ID('tempdb..#CropListDOI_MLS') IS NOT NULL
    DROP TABLE #CropListDOI_MLS;
			
SELECT   -- i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number,
 i.inventory_number,
 a.accession_id
 , a.is_backed_up
 --, a.backup_location1_site_id
 --, a.backup_location2_site_id
 , isnull(a.backup_location1_site_id, a.backup_location2_site_id) As BackupLocation
,i.storage_location_part1	
, a.DOI
,a.mls_status
 ,CASE
	WHEN i.storage_location_part1	=1 THEN 'Long Term'
	WHEN i.storage_location_part1	=2 THEN 'Medium Term'
	ELSE Null
END AS Term

--,i.storage_location_part2	
--,i.storage_location_part3	
--,i.storage_location_part4
,i.quantity_on_hand


		,	i.inventory_id
		--,	tg.genus_name
		--, ts.species_name
		, CASE
		    WHEN tg.genus_name ='Vigna'  AND ts.species_name ='radiata'  THEN 'Vigna Radiata'
			WHEN tg.genus_name ='Vigna'  AND ts.species_name ='unguiculata'  THEN 'Cowpea'
			WHEN tg.genus_name ='Sorghum'  THEN 'Sorghum'
			WHEN tg.genus_name ='Cajanus'  THEN 'Pigeon Pea'
			WHEN tg.genus_name ='Eleusine' THEN 'Finger Millet'
			WHEN tg.genus_name ='Pennisetum'  THEN 'Pearl Millet'
    ELSE NULL

END AS Crop
		,   iv.percent_viable
		, tested_date
		, year(tested_date) as Tested_Year
		, month(tested_date) as Tested_Month
		--,	ts.species_name
		--,  ts.subvariety_name
		--,  ts.variety_name
INTO #CropList

FROM [dbo].[inventory] i Left JOIN [dbo].[inventory_viability] iv 
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
WHERE (tg.Genus_name IN  ('Sorghum','Eleusine','Pennisetum','Cowpea','cajanus','Vigna radiata') 
OR tg.Genus_name = 'Vigna' AND ts.species_name ='unguiculata'
OR tg.Genus_name = 'Vigna' AND ts.species_name ='radiata')
and inventory_number not like '%*%'





select c.*, s.organization_abbrev, s.fao_institute_number 
INTO #CropListFinal 
from #CropList c left join site s on c.BackupLocation = s.site_id


--select distinct accession_id from #CropList  order by accession_id ---42 607
--select distinct accession_id from #CropList  -- 12 083

/*
Sheet # 1
*/



/*
Sheet # 2
*/
-- 1 . Total crops


select crop, count(distinct accession_id) as TotalCrops from  #CropList   group by crop


-- 2. Crops in CEll 1

select crop, count(distinct Accession_id) AS LongTermCount /*,   count(distinct accession_id) as TotalCrops*/ from #CropList where Term like 'Long Term' group by crop


--3.  Crops in cell 2
select crop, count(distinct Accession_id) AS MediumTermCount /*,   count(distinct accession_id) as TotalCrops*/ from #CropList where Term like 'Medium Term' group by crop


-- 4. Crops in both cell 1 and 2

SELECT Long.Crop, count(med.accession_id) as CountBoth FROM 
(
select distinct accession_id, crop from #CropList where  Term like 'Long Term'
) Long
INNER JOIN 
(select distinct accession_id, crop from #CropList where  Term like 'Medium Term' 
)Med
ON Long.accession_id =Med.accession_id
GROUP  BY Long.Crop  


-- 5 Duplicated in a different location NOT in (44,45) and is_backed_up ='Y'

select crop, count(distinct accession_id) as TotalCrops 
from  #CropListFinal WHERE  is_backed_up ='Y' AND BackupLocation NOT in (44,45) group by crop


-- 6 Name of institute where duplicated
select crop,organization_abbrev, count(distinct accession_id) as TotalCrops 
from  #CropListFinal WHERE  is_backed_up ='Y' AND BackupLocation NOT in (44,45) group by crop,organization_abbrev

-- 7 Diuplicated at SGSV 
select crop,organization_abbrev, count(distinct accession_id) as TotalCrops 
from  #CropListFinal WHERE  is_backed_up ='Y' AND BackupLocation NOT in (44,45) AND organization_abbrev = 'SGSV' group by crop,organization_abbrev

-- 8 Safety Duplication between Jan and June 2025

select crop, count(distinct accession_id) as TotalCrops 
from #CropListFinal c inner join [dbo].[order_request_item] o
ON c.inventory_id = o.inventory_id
where  order_request_id in(6132) 
group by  crop

-- 9 Safety Duplication between July and Dec 2025

select crop, count(distinct accession_id) as TotalCrops 
from #CropListFinal c inner join [dbo].[order_request_item] o
ON c.inventory_id = o.inventory_id
where  order_request_id in(6129,6131) 
group by  crop

/*
Sheet # 3

*/
select c.*,o.intended_use_code, ori.status_code,co.job, isnull(co.organization_abbrev, co.secondary_organization_abbrev) as Org_abbrev,YEAR(ori.status_date) as Status_Year, Month(ori.status_date) as Status_Month, co.geography_id, g.country_code
INTO #CropListFinal2
from #CropListFinal c inner join [dbo].[order_request_item] ori
ON c.inventory_id =ori.inventory_id inner join order_request o
ON o.order_request_id = ori.order_request_id inner join cooperator co
ON o.requestor_cooperator_id =co.cooperator_id left join [geography] g
ON co.geography_id =  g.geography_id 

--select * from #CropListFinal2 where status_Year IN(2025) AND  status_Month in(1,2,3,4,5,6) AND org_abbrev not in ('GeRRI') AND status_Code in ('SHIPPED')
-- 1. Accessions Distributed Jan to June 2025 within your institute

-- select distinct org_abbrev from #CropListFinal2   
-- org_abbrev IN ('GeRRI')  status_Year IN(2025) status_Month in(1,2,3,4,5,6)

select crop,Org_abbrev, count(distinct accession_id) as TotalCrops 
from #CropListFinal2 c inner join [dbo].[order_request_item] o
ON c.inventory_id = o.inventory_id
where   status_Year IN(2025) AND  status_Month in(1,2,3,4,5,6) AND org_abbrev  in ('GeRRI') AND o.status_Code in ('SHIPPED')
group by  crop, Org_abbrev



-- 2. Accessions Distributed Jan to June 2025 within your Country (exclude Institute)


select crop,Org_abbrev, count(distinct accession_id) as TotalCrops 
from #CropListFinal2 c inner join [dbo].[order_request_item] o
ON c.inventory_id = o.inventory_id
where   status_Year IN(2025) AND  status_Month in(1,2,3,4,5,6) AND org_abbrev not in ('GeRRI','SGSV') AND o.status_Code in ('SHIPPED')
group by  crop, Org_abbrev


-- 3. Accessions Distributed Jan to June 2025 outside your country

select crop,Org_abbrev, count(distinct accession_id) as TotalCrops 
from #CropListFinal2 c inner join [dbo].[order_request_item] o
ON c.inventory_id = o.inventory_id
where   status_Year IN(2025) AND  status_Month in(1,2,3,4,5,6) AND org_abbrev not in ('GeRRI') AND o.status_Code in ('SHIPPED')
group by  crop, Org_abbrev

-- 4. Type of recepients(breeder, researchers etc)

select crop,Job, count(distinct accession_id) as TotalCrops 
from #CropListFinal2 c inner join [dbo].[order_request_item] o
ON c.inventory_id = o.inventory_id
where   status_Year IN(2025) AND  status_Month in(1,2,3,4,5,6) AND org_abbrev not in ('GeRRI') AND o.status_Code in ('SHIPPED')
group by  crop, Job


			
SELECT   -- i.inventory_number_part1 + ' ' + i.inventory_number_part3 AS Inventory_Number,
 i.inventory_number,
 a.accession_id
 , a.is_backed_up
 --, a.backup_location1_site_id
 --, a.backup_location2_site_id
 , isnull(a.backup_location1_site_id, a.backup_location2_site_id) As BackupLocation
,i.storage_location_part1	
, a.DOI
,a.mls_status
 ,CASE
	WHEN i.storage_location_part1	=1 THEN 'Long Term'
	WHEN i.storage_location_part1	=2 THEN 'Medium Term'
	ELSE Null
END AS Term

--,i.storage_location_part2	
--,i.storage_location_part3	
--,i.storage_location_part4
,i.quantity_on_hand


		,	i.inventory_id
		--,	tg.genus_name
		--, ts.species_name
		, CASE
		    WHEN tg.genus_name ='Vigna'  AND ts.species_name ='radiata'  THEN 'Vigna Radiata'
			WHEN tg.genus_name ='Vigna'  AND ts.species_name ='unguiculata'  THEN 'Cowpea'
			WHEN tg.genus_name ='Sorghum'  THEN 'Sorghum'
			WHEN tg.genus_name ='Cajanus'  THEN 'Pigeon Pea'
			WHEN tg.genus_name ='Eleusine' THEN 'Finger Millet'
			WHEN tg.genus_name ='Pennisetum'  THEN 'Pearl Millet'
    ELSE 'Other Crops'

END AS Crop
		,   iv.percent_viable
		, tested_date
		, year(tested_date) as Tested_Year
		, month(tested_date) as Tested_Month
		--,	ts.species_name
		--,  ts.subvariety_name
		--,  ts.variety_name
INTO #CropListDOI_MLS

FROM [dbo].[inventory] i Left JOIN [dbo].[inventory_viability] iv 
ON iv.inventory_id = i.inventory_id INNER JOIN accession a
ON a.accession_id = i.accession_id INNER JOIN taxonomy_species ts
ON a.taxonomy_species_id = ts.taxonomy_species_id INNER JOIN taxonomy_genus tg
ON ts.taxonomy_genus_id = tg.taxonomy_genus_id
WHERE -- (tg.Genus_name  NOT IN  ('Sorghum','Eleusine','Pennisetum','Cowpea','cajanus','Vigna radiata') 
--OR tg.Genus_name NOT LIKE 'Vigna' AND  ts.species_name NOT LIKE 'unguiculata'
--OR tg.Genus_name NOT LIKE 'Vigna' AND  ts.species_name NOT LIKE'radiata')
--and 
inventory_number not like '%*%'


/*
Sheet # 4

*/
--  Crops declared in MLS

select crop, count(distinct accession_id) as MLS_Count
from  #CropListDOI_MLS WHERE mls_status like 'Y'
group by crop

--  Crops with in DOI

select crop, count(distinct accession_id) as DOI_Count 
from  #CropListDOI_MLS WHERE doi is not null
group by crop

-- 




--select distinct(mls_status) from #CropListDOI_MLS 
--select distinct(doi) from #CropListDOI_MLS 
select crop, count(distinct accession_id) as TotalCrops from  #CropListDOI_MLS   group by crop

select accession_id, crop, * from #CropList where  Term like 'Medium Term'
select crop, count( storage_location_part1) as TotalCells 
from  #CropList where (storage_location_part1 in(1,2))  group by crop having count( accession_id) =  2

select accession_id, crop, isnull(backup_location1_site_id, backup_location2_site_id) As BackupLocation,term 
from #cropList
























--'Sorghum','Eleusine','Pennisetum','Cowpea','cajanus','Vigna radiata'

--Sorghum
--Finger millet
--Pearl millet
--Cowpea
--Pigeonpea
--Vigna radiata


--Sorghum - sorghum
--Finger millet - Eleusine
--Pearl millet - Pennisetum
--Cowpea - vigna unguiculata
--Pigeon pea - cajanus
--Mung bean - vigna radiata
