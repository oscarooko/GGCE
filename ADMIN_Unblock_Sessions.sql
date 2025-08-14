
--Find the blocking SPIDs/ Sessions

SELECT * FROM sys.dm_exec_requests WHERE blocking_session_id <>0;

--Unblock the blocking SPIDs/ Sessions

Select * from DATABASECHANGELOGLOCK
Update DATABASECHANGELOGLOCK set LOCKED = 0, LOCKGRANTED=null, LOCKEDBY=null


