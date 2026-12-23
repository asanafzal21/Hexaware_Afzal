USE retail_inventory;

-- Run each statement separately; each is expected to fail.

-- 1. Duplicate primary key: SKU1001 already exists.
INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU1001','Duplicate Mouse',1,1);

-- 2. Missing parent: category_id 9999 does not exist.
INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('SKU1099','Unknown Category Product',9999,1);

-- 3. Negative quantity violates CHECK (quantity >= 0).
INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level)
VALUES ('SKU1001',2,-10,5);

-- 4. NULL in mandatory supplier_phone violates NOT NULL.
INSERT INTO suppliers (supplier_name, supplier_phone)
VALUES ('NULL Phone Supplier',NULL);
