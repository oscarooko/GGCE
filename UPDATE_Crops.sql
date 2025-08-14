--Update misspelled crop names, and delete incorrect/redundant ones
-- For updates, update Modified_Date and Modified_By columns
-- For inserts, update Modified_Date, created_Date, Modified_Date and Modified_By columns
-- Self = 4057

  --select * from crop where crop_id = 62

USE GGCE_GeRRI;
GO

--select * from crop where crop_id in(63,62)
--select * from crop_trait where crop_id in(63,62)

--	1. Update Incorrect crop_Id in dependant table


BEGIN TRAN
--SELECT * 
	UPDATE crop_trait
	SET crop_id =CASE
					WHEN crop_id =62 THEN 63
					WHEN crop_id =10 THEN 9
					WHEN crop_id =12 THEN 13
					WHEN crop_id =17 THEN 18
					WHEN crop_id =22 THEN 23
					WHEN crop_id =27 THEN 28
					WHEN crop_id =35 THEN 34
					WHEN crop_id =37 THEN 38
					WHEN crop_id =40 THEN 41
					WHEN crop_id =49 THEN 50
					WHEN crop_id =57 THEN 58
					WHEN crop_id =60 THEN 59
					WHEN crop_id =70 THEN 69
					WHEN crop_id =72 THEN 73
					WHEN crop_id =76 THEN 75
					WHEN crop_id =90 THEN 89
					WHEN crop_id =95 THEN 93
					WHEN crop_id =102 THEN 103
					WHEN crop_id =111 THEN 112
					WHEN crop_id =115 THEN 114
					WHEN crop_id =117 THEN 118
					WHEN crop_id =139 THEN 138
					WHEN crop_id =143 THEN 142
					WHEN crop_id =159 THEN 156
					WHEN crop_id =160 THEN 156
					WHEN crop_id =168 THEN 169
					WHEN crop_id =189 THEN 188
					WHEN crop_id =193 THEN 194
					WHEN crop_id =200 THEN 199
					WHEN crop_id =201 THEN 199
					WHEN crop_id =225 THEN 226
					WHEN crop_id =238 THEN 237
					WHEN crop_id =268 THEN 267
					WHEN crop_id =306 THEN 307
								ELSE crop_id
					END,
	modified_date = GETDATE(),
    modified_by = 4057
	WHERE crop_id in(62,10,12,17,22,27,35,37,40,49,57,60,70,72,76,90
	,95,102,111,115,117,139,143,159,160,168,189,193,200,201,225,238,268,306);

--	2. Delete redundant/wrong crops

	DELETE 
	FROM crop 
	where crop_id IN (62,10,12,17,22,27,35,37,40,49,57,60,70,72,76,90
	,95,102,111,115,117,139,143,159,160,168,189,193,200,201,225,238,268,306)

--	3. Update Crop Names

UPDATE crop
SET 
    [name] = CASE 
				WHEN crop_id = 9 THEN 'Amaranth'
				WHEN crop_id = 13 THEN 'Bambara nut'
				WHEN crop_id = 18 THEN 'Bitter guard'
				WHEN crop_id = 23 THEN 'Black nightshade'
				WHEN crop_id = 28 THEN 'Boma rhodes'
				WHEN crop_id = 34 THEN 'Bullrush millet'
				WHEN crop_id = 38 THEN 'Bushrye grass'
				WHEN crop_id = 41 THEN 'Cabbage tree'
				WHEN crop_id =  50 THEN 'Citronella grass'
				WHEN crop_id = 58 THEN 'Columbus grass'
				WHEN crop_id = 59 THEN 'Common Bean'
				WHEN crop_id = 63 THEN 'Cowpea'
				WHEN crop_id = 69 THEN 'cucumber'
				WHEN crop_id = 73 THEN 'Devils apple'
				WHEN crop_id = 75 THEN 'Dolichos'
				WHEN crop_id = 89 THEN 'Ethiopian mustard'
				WHEN crop_id = 93 THEN 'Finger millet'
               END,
    modified_date = GETDATE(),
    modified_by = 4057
WHERE crop_id IN (62,10,12,17,22,27,35,37,40,49,57,60,70,72,76,90
	,95,102,111,115,117,139,143,159,160,168,189,193,200,201,225,238,268,306);

--COMMIT

ROLLBACK





                                      


                                      


