


USE  GGCE_GeRRI

select table_schema, table_name, column_name
from INFORMATION_SCHEMA.COLUMNS 
WHERE COLUMN_NAME like '%latit%' or COLUMN_NAME like '%long%' or COLUMN_NAME like'%alti%'



-- Updating Longitudes and Latitudes

--Data to update is in the new table GBK_Locations

/*

-- Check for data to update

SELECT c.*, a.accession_number, a.accession_id, s.latitude, s.longitude, s.elevation_meters
FROM CoordinatesCSV c inner join accession a
ON c.NATACCENUM = a.accession_number
INNER JOIN accession_source s 
ON a.accession_id = s.accession_id
WHERE c.Latitude <> s.latitude OR c.Longitude <> s.Longitude
AND s.latitude IS NULL  AND  c.Latitude  is NOT NULL
/*


--SELECT * 

----Begin Tran
----UPDATE c
----SET ALTITUDE = REPLACE(ALTITUDE, 'm', '')
--FROM CoordinatesCSV  c
--where Altitude like '%m%'

Commit

select elevation_meters
from accession_source
where elevation_meters is null

select ROUND(ALTITUDE, 0), * from CoordinatesCSV c
where ALTITUDE like '%.%'


Begin Tran
UPDATE  c
SET ALTITUDE = ROUND(ALTITUDE, 0)
from CoordinatesCSV c
where ALTITUDE like '%.%'
Commit

select * from CoordinatesCSV where altitude is null
*/

-- Update the Latidudes
*/

Begin Tran
UPDATE CoordinatesCSV
SET NATACCENUM = RTRIM(LTRIM(NATACCENUM))
Commit

-- check for nulls

select * from CoordinatesCSV where Latitude like 'Null'
select count(*) from accession_source where longitude is not null 
select count(*) from accession_source where latitude is not null 
where NATACCENUM is null or Longitude is null  or Latitude is Null


BEGIN Tran
UPDATE s
SET s.latitude =c.latitude
FROM CoordinatesCSV c inner join accession a
ON c.NATACCENUM = a.accession_number
INNER JOIN accession_source s 
ON a.accession_id = s.accession_id
WHERE (s.Latitude <> c.latitude AND c.latitude is not null)
OR ((s.Latitude LIKE 'NULL' OR s.Latitude is NULL)  AND  c.Latitude  is NOT NULL)
--rollback
commit

-- Update the Longitudes
BEGIN Tran
UPDATE s
SET s.longitude =c.longitude
FROM CoordinatesCSV c inner join accession a
ON c.NATACCENUM = a.accession_number
INNER JOIN accession_source s 
ON a.accession_id = s.accession_id
WHERE (s.longitude <> c.longitude and c.longitude is not null) 
OR ((s.longitude LIKE 'NULL'  OR s.longitude IS NULL)  AND  c.longitude  is NOT NULL)
--rollback
commit

-- Update the Elevations
BEGIN Tran
UPDATE s
SET s.elevation_meters = C.ALTITUDE
FROM CoordinatesCSV c inner join accession a
ON c.NATACCENUM = a.accession_number
INNER JOIN accession_source s 
ON a.accession_id = s.accession_id
WHERE (s.elevation_meters <> c.Altitude and c.Altitude is not null)
OR ((s.elevation_meters LIKE 'NULL' OR s.elevation_meters IS NULL)   AND  c.Altitude  is NOT NULL)
rollback
--commit


select a.latitude, longitude  
from accession_source a inner join CoordinatesCSV c
ON c.NATACCENUM = a.accession_number
INNER JOIN accession s 
ON a.accession_id = s.accession_id
where a.longitude is null and c.NATACCENUM is not null


SELECT c.*,s.accession_id
FROM CoordinatesCSV c LEFT join accession a
ON c.NATACCENUM = a.accession_number
INNER JOIN accession_source s 
ON a.accession_id = s.accession_id
WHERE a.accession_id is null


select * from accession_source where latitude is not null


SELECT top 3 * FROM CoordinatesCSV -- (20, 984)

select  a.accession_number,  s.latitude, s.longitude,s.elevation_meters
from accession_source s inner join accession a
ON s.accession_id =  a.accession_id
WHERE elevation_meters is null and a.accession_number IN
(
SELECT NATACCENUM FROM CoordinatesCSV
)

order by a.accession_number ASC

SELECT * FROM CoordinatesCSV
WHERE NATACCENUM IN
(
select  a.accession_number --,  s.latitude, s.longitude,s.elevation_meters
from accession_source s inner join accession a
ON s.accession_id =  a.accession_id
)
order by nataccenum asc
