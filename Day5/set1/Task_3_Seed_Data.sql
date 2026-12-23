USE retail_inventory;

INSERT INTO categories (category_name) VALUES
('Electronics'), ('Home Appliances'), ('Groceries'), ('Furniture'),
('Stationery'), ('Clothing'), ('Footwear'), ('Sports'),
('Personal Care'), ('Toys');

INSERT INTO suppliers (supplier_name, supplier_phone) VALUES
('Apex Traders','9000000001'), ('Bright Wholesale','9000000002'),
('City Distributors','9000000003'), ('Delta Supply Co','9000000004'),
('Evergreen Suppliers','9000000005'), ('FirstChoice Trading','9000000006'),
('Global Goods','9000000007'), ('Horizon Supply','9000000008'),
('Ideal Merchants','9000000009'), ('Jupiter Distributors','9000000010');

INSERT INTO warehouses (warehouse_name) VALUES
('North Warehouse'), ('South Warehouse'), ('East Warehouse'),
('West Warehouse'), ('Central Warehouse'), ('Warehouse 06'),
('Warehouse 07'), ('Warehouse 08'), ('Warehouse 09'), ('Warehouse 10');

INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES
('SKU1001','Wireless Mouse',1,1), ('SKU1002','LED Desk Lamp',2,2),
('SKU1003','Coffee Pack',3,3), ('SKU1004','Office Chair',4,4),
('SKU1005','Notebook Set',5,5), ('SKU1006','Cotton T-Shirt',6,6),
('SKU1007','Running Shoes',7,7), ('SKU1008','Football',8,8),
('SKU1009','Hand Wash',9,9), ('SKU1010','Building Blocks',10,10);

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level) VALUES
('SKU1001',1,50,10), ('SKU1002',2,35,8), ('SKU1003',3,100,20),
('SKU1004',4,15,5), ('SKU1005',5,80,15), ('SKU1006',6,45,10),
('SKU1007',7,25,6), ('SKU1008',8,30,7), ('SKU1009',9,60,12),
('SKU1010',10,40,9);
