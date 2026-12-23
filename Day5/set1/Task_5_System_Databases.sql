USE retail_inventory;

-- information_schema: metadata about databases, tables, columns and constraints.
SELECT SCHEMA_NAME FROM information_schema.SCHEMATA ORDER BY SCHEMA_NAME;

-- mysql: accounts, privileges and server configuration tables.
SHOW TABLES FROM mysql;

-- performance_schema: server runtime and performance instrumentation.
SHOW TABLES FROM performance_schema;

-- sys: human-friendly views over performance and metadata information.
SHOW FULL TABLES FROM sys;

-- Application tables, storage engine and estimated row count.
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory'
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Exact row counts (InnoDB TABLE_ROWS is an estimate).
SELECT 'categories' AS table_name, COUNT(*) AS exact_rows FROM categories
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'inventory', COUNT(*) FROM inventory;
