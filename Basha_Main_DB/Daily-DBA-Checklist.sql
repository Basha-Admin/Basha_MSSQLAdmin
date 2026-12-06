-- Server Health check:

SELECT @@SERVERNAME AS ServerName, GETDATE() AS CheckTime;
GO

-- Drives health check:

EXEC xp_fixeddrives;
GO

-- Database Status check:

SELECT name, state_desc, recovery_model_desc
FROM sys.databases;
GO

-- Backup check:

SELECT TOP 10 database_name, backup_start_date, type
FROM msdb.dbo.backupset
ORDER BY backup_start_date DESC;
GO

-- Failed Jobs check:

SELECT TOP 10 j.name AS JobName, h.run_status
FROM msdb.dbo.sysjobs j
JOIN msdb.dbo.sysjobhistory h ON j.job_id = h.job_id
WHERE h.run_status = 0
ORDER BY h.run_date DESC;
GO

-- Log Space check:

DBCC SQLPERF(LOGSPACE);
GO
