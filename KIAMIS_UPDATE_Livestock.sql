-- Populate Livestock Feed Details


INSERT INTO [dbo].[FarmerLivestockFeedDetailsTbl]
           ([farmer_id]
           ,[feed_name]
           ,[livestock_name]
           ,[livestock_sub_category]
           ,[livestock_category])
--select top 5  *		   FROM [dbo].[FarmerLivestockFeedDetailsTbl]
SELECT 
	f.farmer_id, 
	f.varlab as feed_name,
	SUBSTRING(d.Livestock_code, CHARINDEX('.', d.Livestock_code) + 1, LEN(d.Livestock_code)) AS livestock_name,
	SUBSTRING(d.Livestock_subcategory_code, CHARINDEX('.', d.Livestock_subcategory_code) + 1, LEN(d.Livestock_subcategory_code)) AS Livestock_subcategory_name,
	SUBSTRING(d.Livestock_category_code, CHARINDEX('.', d.Livestock_category_code) + 1, LEN(d.Livestock_category_code)) AS livestck_category_name
	--LEFT(d.Livestock_category_code, CHARINDEX('.', d.Livestock_category_code) - 1) AS category_code,
	--LEFT(d.Livestock_code, CHARINDEX('.', d.Livestock_code) - 1) AS Livestock_code,
	--LEFT(d.Livestock_subcategory_code, CHARINDEX('.', d.Livestock_subcategory_code) - 1) AS Livestock_subcategory_code
FROM data_label d inner join [TestFarmers].[dbo].[FeedsWithLabelsView] f 
on d.farmer_id = f.farmer_id;

--check
-- select * from  [dbo].[FarmerLivestockFeedDetailsTbl] /*currently 5654 records */


-- Populate Farmers Livestock Details

USE [TestFarmers]
GO

INSERT INTO [dbo].[FarmerLivestockDetailsTbl]
           ([farmer_id]
           ,[livestock_name]
           ,[livestock_detail]
           ,[male_livestock_count]
           ,[female_livestock_count]
           ,[total_livestock_count]
           ,[production_system]
           ,[livestock_category]
           ,[livestock_sub_category])
     --VALUES


-- select * from [dbo].[FarmerLivestockDetailsTbl]
SELECT distinct l.farmer_id
		, l.varlab as livestock_Detail
		, k.livestock_name
		--, k.livestock_detail
		, male_livestock_count = 0
		, female_livestock_count = 0
		, livestock_count = 0
		, k.production_system
		, k.livestock_Category
		, k.livestock_subcategory
FROM [dbo].[LivestockDetailsWithLabelsView] l inner Join [dbo].[KIAMIS_LivestockDetailsView] k
on l.farmer_id = k.farmer_id


-- Update total Animal counts

select farmer_id     
	  ,[total_cattle]
      ,[total_sheep]
      ,[total_goat]
      ,[total_rabbit]
      ,[total_pig]
      ,[total_equine]
      ,[total_camel]
      ,[total_broiler]
      ,[total_layer]
      ,[total_other_poultry]
      ,[total_quail_pigeon]
      ,[total_ostrich]
      ,[total_livestock]
from [dbo].[data_label]

select * from [dbo].[FarmerLivestockDetailsTbl]

select top 2  * from [dbo].[KIAMIS_LivestockDetailsView]
select top 2  * from [dbo].[LivestockDetailsView] --where Attribute like '%male%'
select   * from [dbo].[LivestockDetailsWithLabelsView]

SELECT farmer_id,
	
    varlab,
    CASE 
        WHEN CHARINDEX(' ', varlab) > 0 THEN LEFT(varlab, CHARINDEX(' ', varlab) - 1)
        ELSE varlab
    END AS gender,
	*

FROM [dbo].[LivestockDetailsWithLabelsView];






select top 5  *		   FROM [dbo].[FarmerLivestockFeedDetailsTbl]
select top 5  farmer_id,* FROM  [TestFarmers].[dbo].[FeedsWithLabelsView]
select top 5  *		   FROM [dbo].[FeedsView]
--select top 5  *		   FROM [KIAMIS_StagingV2].[dbo].[FarmerLivestockDetailsTbl]
select top 3 * from [dbo].[data_label]

select top 5  *		   FROM [dbo].[FarmerLivestockFeedDetailsTbl]
--select top 5  farmer_id,* FROM  [TestFarmers].[dbo].[FeedsWithLabelsView]
SELECT f.farmer_id, f.varlab as feed_name,   
    LEFT(d.Livestock_category_code, CHARINDEX('.', d.Livestock_category_code) - 1) AS category_code,
    SUBSTRING(d.Livestock_category_code, CHARINDEX('.', d.Livestock_category_code) + 1, LEN(d.Livestock_category_code)) AS category_name,

    LEFT(d.Livestock_code, CHARINDEX('.', d.Livestock_code) - 1) AS Livestock_code,
    SUBSTRING(d.Livestock_code, CHARINDEX('.', d.Livestock_code) + 1, LEN(d.Livestock_code)) AS livestock_name,


	    LEFT(d.Livestock_subcategory_code, CHARINDEX('.', d.Livestock_subcategory_code) - 1) AS Livestock_subcategory_code,
    SUBSTRING(d.Livestock_subcategory_code, CHARINDEX('.', d.Livestock_subcategory_code) + 1, LEN(d.Livestock_subcategory_code)) AS Livestock_subcategory_namee

FROM data_label d inner join [TestFarmers].[dbo].[FeedsWithLabelsView] f 
on d.farmer_id = f.farmer_id;


select top 5 * FROM  [dbo].[data_label]
select top 5 * FROM  [dbo].[Data_Variables]


