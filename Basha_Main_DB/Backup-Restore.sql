USE Basha_Main_DB;
Go

FULL BACKUP - Daily Night 11 PM Job
  
BACKUP DATABASE Basha_Main_DB
TO DISK = 'D:\Backup\Basha_Main_DB_Full.bak'
WITH INIT, COMPRESSION;
GO

DIFFERENTIAL BACKUP - Every 4 Hours
  
BACKUP DATABASE Basha_Main_DB
TO DISK = 'D:\Backup\Basha_Main_DB_Diff.bak'
WITH DIFFERENTIAL, COMPRESSION;
GO
  
LOG BACKUP - Every 15 Min
  
BACKUP LOG Basha_Main_DB
TO DISK = 'D:\Backup\Basha_Main_DB_Log.trn'
WITH COMPRESSION;
GO

SINGLE TABLE BACKUP - Before Any Delete/Update
  
SELECT * INTO Customers_Backup_20261205
FROM Customers;
GO

 RESTORE - New Server / Test Server 
  
RESTORE DATABASE Basha_Main_DB_Test
FROM DISK = 'D:\Backup\Basha_Main_DB_Full.bak'
WITH MOVE 'Basha_Main_DB' TO 'D:\Data\Basha_Main_DB_Test.mdf',
MOVE 'Basha_Main_DB_log' TO 'D:\Data\Basha_Main_DB_Test_log.ldf',
NORECOVERY;
GO

 CHECK BACKUP HISTORY
SELECT database_name, backup_start_date, type, backup_size
FROM msdb.dbo.backupset
WHERE database_name = 'Basha_Main_DB'
ORDER BY backup_start_date DESC;
GO
