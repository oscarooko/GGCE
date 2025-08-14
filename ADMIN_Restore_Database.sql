-- Step 1: Find the logical file names in the backup
RESTORE FILELISTONLY 
FROM DISK = 'C:\Users\DomainRename\Downloads\20250721_GGCE_GeRRI_PROD.bak';




USE [master]
RESTORE DATABASE [GeRRI_Test] 
FROM  DISK = N'C:\Users\DomainRename\Downloads\20250721_GGCE_GeRRI_PROD.bak' WITH  FILE = 1, 
MOVE N'gringlobal' TO N'C:\Users\DomainRename\GeRRI_Test.mdf',  
MOVE N'gringlobal_log' TO N'C:\Users\DomainRename\GeRRI_Test.ldf',  
NOUNLOAD,  STATS = 5

GO




