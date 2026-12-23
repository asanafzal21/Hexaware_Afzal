USE retail_inventory;

-- Correct supplier phone: before
SELECT supplier_id, supplier_name, supplier_phone
FROM suppliers WHERE supplier_name = 'Apex Traders';

UPDATE suppliers
SET supplier_phone = '9111111111'
WHERE supplier_name = 'Apex Traders';

-- Correct supplier phone: after
SELECT supplier_id, supplier_name, supplier_phone
FROM suppliers WHERE supplier_name = 'Apex Traders';

-- Remove discontinued SKU SKU1010: before
SELECT p.sku, p.product_name, i.warehouse_id, i.quantity
FROM products p LEFT JOIN inventory i ON i.sku = p.sku
WHERE p.sku = 'SKU1010';

-- Delete child inventory row first because FK uses ON DELETE RESTRICT.
DELETE FROM inventory WHERE sku = 'SKU1010';
DELETE FROM products WHERE sku = 'SKU1010';

-- Remove discontinued SKU: after (returns no rows)
SELECT p.sku, p.product_name, i.warehouse_id, i.quantity
FROM products p LEFT JOIN inventory i ON i.sku = p.sku
WHERE p.sku = 'SKU1010';
