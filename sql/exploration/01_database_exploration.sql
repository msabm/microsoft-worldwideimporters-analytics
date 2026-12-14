/*
Exploring the database and understanding the data structure - 
Meta data review
*/

USE WideWorldImporters;
GO

-- 1. Database contents
SELECT DB_NAME() AS DatabaseName,
       @@SERVERNAME AS ServerName,
       GETDATE() AS CurrentDateTime;
GO


-- 2. Expolring the schema
SELECT name as SchemaName
FROM sys.schemas
WHERE name NOT IN ('sys', 'INFORMATION_SCHEMA')
ORDER BY name;
GO


-- 3. Exploring all user tables
SELECT s.name as SchemaName,
    t.name as TableName,
    t.create_date as TableCreationDate
FROM sys.tables t
INNER JOIN sys.schemas s 
    ON t.schema_id = s.schema_id
ORDER BY s.name, t.name;
GO


-- 4. Counting tables in each schema
SELECT s.name as SchemaName,
    COUNT(t.object_id) as TableCount
FROM sys.schemas s
LEFT JOIN sys.tables t 
    ON s.schema_id = t.schema_id
WHERE s.name NOT IN ('sys', 'INFORMATION_SCHEMA')
GROUP BY s.name
ORDER BY s.name;
GO


-- 5. Exploring table columns and data types
SELECT s.name as SchemaName,
    t.name as TableName,
    c.column_id as ColumnPosition,
    c.name as ColumnName,
    ty.name as DataType,
    c.max_length as MaxLength,
    c.is_nullable as IsNullable
FROM sys.tables t
INNER JOIN sys.schemas s 
    ON t.schema_id = s.schema_id
INNER JOIN sys.columns c
    ON t.object_id = c.object_id
INNER JOIN sys.types ty
    ON c.user_type_id = ty.user_type_id
ORDER BY s.name, t.name, c.column_id;
GO


-- 6. Exploring primary keys
SELECT s.name as SchemaName,
    t.name as TableName,
    kc.name as PrimaryKeyName
FROM sys.key_constraints kc
INNER JOIN sys.tables t 
    ON kc.parent_object_id = t.object_id
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE kc.type = 'PK'
ORDER BY s.name, t.name;
GO


-- 7. Exploring foreign keys
SELECT OBJECT_SCHEMA_NAME(fk.parent_object_id) AS SchemaName,
    OBJECT_NAME(fk.parent_object_id) AS ReferencingTableName,
    COL_NAME(fkc.parent_object_id, fkc.parent_column_id) AS ForeignKeyColumnName,
    OBJECT_NAME(fkc.referenced_object_id) AS ReferencedTableName,
    COL_NAME(fk.referenced_object_id, fkc.referenced_column_id) AS ReferencedColumnName
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc 
    ON fk.object_id = fkc.constraint_object_id
ORDER BY SchemaName, ReferencingTableName;
GO