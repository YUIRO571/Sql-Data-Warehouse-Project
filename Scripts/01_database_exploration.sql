USE datawarehouse;
GO

SELECT DB_NAME() AS current_database;

SELECT
    s.name AS schema_name,
    o.name AS object_name,
    o.type_desc AS object_type
FROM sys.objects AS o
JOIN sys.schemas AS s
    ON o.schema_id = s.schema_id
WHERE o.is_ms_shipped = 0
  AND o.type IN ('U', 'V', 'P')
ORDER BY s.name, o.type_desc, o.name;

SELECT
    s.name AS schema_name,
    COUNT(*) AS object_count
FROM sys.objects AS o
JOIN sys.schemas AS s
    ON o.schema_id = s.schema_id
WHERE o.is_ms_shipped = 0
GROUP BY s.name
ORDER BY s.name;
