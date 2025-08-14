

IF OBJECT_ID('tempdb..#GenusTested') IS NOT NULL
    DROP TABLE #GenusTested;



;WITH Tested AS
(
SELECT iv.[inventory_viability_id]
      ,iv.[inventory_id]
      ,iv.[tested_date]
      , CASE 
    --WHEN iv.[tested_date] BETWEEN '2024-07-01' AND '2024-09-30' THEN 'Q1'
    --WHEN iv.[tested_date] BETWEEN '2024-10-01' AND '2024-12-31' THEN 'Q2'
    --WHEN iv.[tested_date] BETWEEN '2025-01-01' AND '2025-03-31' THEN 'Q3'
    --WHEN iv.[tested_date] BETWEEN '2025-04-01' AND '2025-06-30' THEN 'Q4'
    --ELSE NULL  -- For dates outside fiscal year 2024-2025
    --WHEN iv.[tested_date] BETWEEN '2024-07-01' AND '2024-09-30' THEN 'Q1'
    WHEN MONTH(iv.[tested_date]) IN('7','8','9') THEN 'Q1'
    WHEN MONTH(iv.[tested_date]) IN('10','11','12')  THEN 'Q2'
    WHEN MONTH(iv.[tested_date]) IN('1','2','3') THEN 'Q3'
    WHEN MONTH(iv.[tested_date]) IN('4','5','6') THEN 'Q4'
    ELSE NULL

END AS fiscal_quarter
FROM [dbo].[inventory_viability] iv 
WHERE iv.[tested_date] BETWEEN '2024-07-01'  AND '2025-06-30'
)   --- 13 250

SELECT l.[inventory_viability_id]
      ,l.[inventory_id]
      ,l.[tested_date]
      ,l.fiscal_quarter
      ,tg.genus_name
INTO #GenusTested
FROM [dbo].[inventory] i  LEFT join Tested l ON l.[inventory_id] = i.inventory_id
INNER JOIN [dbo].[accession] a ON i.accession_id = a.accession_id
INNER JOIN [taxonomy_species] ts ON ts.taxonomy_species_id = a.taxonomy_species_id
INNER JOIN [taxonomy_genus] tg ON tg.taxonomy_genus_id = ts.taxonomy_genus_id
WHERE l.[inventory_viability_id] is not null;

 --SELECT * FROM #GenusTested

SELECT genus_name AS Genus_Name,  count(genus_name) AS Count_Genus FROM #GenusTested WHERE fiscal_quarter like 'Q1' GROUP BY genus_name 
SELECT genus_name AS Genus_Name,  count(genus_name) AS Count_Genus FROM #GenusTested WHERE fiscal_quarter like 'Q2' GROUP BY genus_name 
SELECT genus_name AS Genus_Name,  count(genus_name) AS Count_Genus FROM #GenusTested WHERE fiscal_quarter like 'Q3' GROUP BY genus_name 
SELECT genus_name AS Genus_Name,  count(genus_name) AS Count_Genus FROM #GenusTested WHERE fiscal_quarter like 'Q4' GROUP BY genus_name 


/*
SELECT i.[inventory_id]
      ,i.[inventory_number_part1]
      ,i.[inventory_number_part2]
      ,i.[inventory_number_part3]
      ,i.[accession_id]
      ,i.[inventory_number]
  FROM [dbo].[inventory] i

SELECT a.[accession_id]
      ,a.[accession_number_part1]
      ,a.[accession_number_part2]
      ,a.[accession_number_part3]
      ,a.[taxonomy_species_id]
      ,a.[accession_number]
  FROM [dbo].[accession] a


SELECT ts.[taxonomy_species_id]
      ,ts.[species_name]
      ,ts.[taxonomy_genus_id]
  FROM [dbo].[taxonomy_species] ts

  SELECT tg.[taxonomy_genus_id]
      ,tg.[genus_name]
      ,tg.[subgenus_name]
      ,tg.[section_name]
      ,tg.[subsection_name]
   FROM [dbo].[taxonomy_genus] tg


   */