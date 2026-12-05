Daily batch job running.And dowload that jobs report on Excel formate to the daily report BAU activity on PROD servers.
  
MAINTENANCE - INDEX REBUILD - Weekly Sunday run this Job.
  
If index is slow, we can create Rebuild.

ALTER INDEX ALL ON Sales REBUILD;
ALTER INDEX ALL ON Customers REBUILD;
GO

MAINTENANCE - STATISTICS UPDATE job:

UPDATE STATISTICS Sales;
UPDATE STATISTICS WITH FULLSCAN Customers;
GO

CHECK DB INTEGRITY:
DBCC CHECKDB (Basha_Main_DB);
GO
