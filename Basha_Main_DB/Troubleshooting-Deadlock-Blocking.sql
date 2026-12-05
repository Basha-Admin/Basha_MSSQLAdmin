BLOCKING :
EXEC sp_who2;
GO
  
Blocking query:
SELECT session_id,
       blocking_session_id AS Blocked_By,
       wait_type,
       wait_time,
       wait_resource,
       status,
       login_name,
       program_name
FROM sys.dm_exec_requests
WHERE blocking_session_id <> 0;
GO

Check Deadlock Count - Performance Counter:

SELECT cntr_value AS Deadlocks_Per_Sec
FROM sys.dm_os_performance_counters
WHERE counter_name = 'Number of Deadlocks/sec' AND instance_name = '_Total';
GO

CPU & MEMORY PRESSURE CHECK:

SELECT TOP 10 record_id, event_time,
       SQLProcessUtilization AS SQL_CPU,
       SystemIdle AS System_Idle
FROM (SELECT record_id, event_time,
             SQLProcessUtilization,
             SystemIdle
      FROM (SELECT timestamp AS event_time,
                   record.value('(./Record/SchedulerMonitorEvent/SystemHealth/SystemIdle)[1]', 'int') AS SystemIdle,
                   record.value('(./Record/SchedulerMonitorEvent/SystemHealth/ProcessUtilization)[1]', 'int') AS SQLProcessUtilization,
                   record.value('(./Record/@id)[1]', 'int') AS record_id
            FROM sys.dm_os_ring_buffers
            WHERE ring_buffer_type = N'RING_BUFFER_SCHEDULER_MONITOR'
            AND record LIKE N'%<SystemHealth>%') AS x) AS y
ORDER BY record_id DESC;
GO
