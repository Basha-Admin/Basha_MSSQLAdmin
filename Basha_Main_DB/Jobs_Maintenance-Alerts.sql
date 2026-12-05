SQL Agent Jobs-All jobs status check:

SELECT j.name AS Job_Name,
       j.enabled AS Is_Enabled,
       h.run_date,
       h.run_time,
       CASE h.run_status
           WHEN 0 THEN 'Failed'
           WHEN 1 THEN 'Succeeded'
           WHEN 2 THEN 'Retry'
           WHEN 3 THEN 'Canceled'
       END AS Status,
       h.message AS Message
FROM msdb.dbo.sysjobs j
LEFT JOIN msdb.dbo.sysjobhistory h ON j.job_id = h.job_id
WHERE h.run_date = CAST(CONVERT(VARCHAR, GETDATE(), 112) AS INT)
ORDER BY h.run_time DESC;
GO

Check failed jobs-24hours:

SELECT j.name AS Job_Name, h.run_date, h.run_time, h.message
FROM msdb.dbo.sysjobs j
JOIN msdb.dbo.sysjobhistory h ON j.job_id = h.job_id
WHERE h.run_status = 0
AND h.run_date >= CAST(CONVERT(VARCHAR, DATEADD(DAY, -1, GETDATE()), 112) AS INT);
GO

MAINTENANCE - INDEX REBUILD / REORGANIZE:

SELECT OBJECT_NAME(ips.object_id) AS Table_Name,
       i.name AS Index_Name,
       ips.avg_fragmentation_in_percent,
       ips.page_count
FROM sys.dm_db_index_physical_stats(DB_ID('Basha_Main_DB'), NULL, NULL, NULL, 'LIMITED') ips
JOIN sys.indexes i ON ips.object_id = i.object_id AND ips.index_id = i.index_id
WHERE ips.avg_fragmentation_in_percent > 5
ORDER BY ips.avg_fragmentation_in_percent DESC;
GO

-- Rebuild Index
ALTER INDEX ALL ON dbo.Employees REBUILD;
GO

Log file Full:

DBCC SQLPERF(LOGSPACE);
GO
