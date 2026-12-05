Always-on availability group healthcheck:

SELECT 
  ag.name AS AG_Name,
  ar.replica_server_name,
  ar.availability_mode_desc,
  ar.failover_mode_desc,
  ars.role_desc,
  ars.synchronization_health_desc,
  ars.connected_state_desc
FROM sys.availability_groups ag
JOIN sys.availability_replicas ar ON ag.group_id = ar.group_id
JOIN sys.dm_hadr_availability_replica_states ars ON ar.replica_id = ars.replica_id;
GO

Always on Databases Sync or not:

SELECT 
  db.name AS DatabaseName,
  drs.synchronization_state_desc,
  drs.synchronization_health_desc,
  drs.log_send_queue_size,
  drs.redo_queue_size
FROM sys.dm_hadr_database_replica_states drs
JOIN sys.databases db ON drs.database_id = db.database_id;
GO

Clustering nodes and failover health check:

SELECT 
  NodeName,
  status_desc,
  is_current_owner
FROM sys.dm_os_cluster_nodes;
GO

SELECT * FROM sys.dm_hadr_cluster_members;
GO

