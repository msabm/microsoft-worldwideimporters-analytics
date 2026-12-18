/*
Table row count exploration
*/

USE WideWorldImporters;
GO


SELECT s.name AS SchemaName,
	t.name AS TableName,
	SUM(p.rows) AS ApproximateRowCount
FROM sys.tables AS t
INNER JOIN sys.schemas AS s
	ON t.schema_id = s.schema_id
INNER JOIN sys.partitions AS p
	ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1) AND s.name 
	IN ('Sales', 'Purchasing', 'Warehouse', 'Application')
GROUP BY s.name, t.name
ORDER BY s.name, ApproximateRowCount DESC;
GO