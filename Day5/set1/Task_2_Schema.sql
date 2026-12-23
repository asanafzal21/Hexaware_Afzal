-- Retail Inventory Management schema (MySQL 8.0+)
CREATE DATABASE IF NOT EXISTS retail_inventory;
USE retail_inventory;

CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL,
  CONSTRAINT uq_categories_name UNIQUE (category_name)
) ENGINE=InnoDB;

CREATE TABLE suppliers (
  supplier_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(120) NOT NULL,
  supplier_phone VARCHAR(25) NOT NULL,
  CONSTRAINT uq_suppliers_name UNIQUE (supplier_name),
  CONSTRAINT uq_suppliers_phone UNIQUE (supplier_phone)
) ENGINE=InnoDB;

CREATE TABLE warehouses (
  warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_name VARCHAR(120) NOT NULL,
  CONSTRAINT uq_warehouses_name UNIQUE (warehouse_name)
) ENGINE=InnoDB;

CREATE TABLE products (
  sku VARCHAR(20) PRIMARY KEY,
  product_name VARCHAR(150) NOT NULL,
  category_id INT NOT NULL,
  supplier_id INT NOT NULL,
  CONSTRAINT fk_products_category FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id)
    REFERENCES suppliers(supplier_id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory (
  sku VARCHAR(20) NOT NULL,
  warehouse_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 0,
  reorder_level INT NOT NULL DEFAULT 5,
  PRIMARY KEY (sku, warehouse_id),
  CONSTRAINT chk_inventory_quantity CHECK (quantity >= 0),
  CONSTRAINT chk_inventory_reorder CHECK (reorder_level >= 0),
  CONSTRAINT fk_inventory_product FOREIGN KEY (sku)
    REFERENCES products(sku)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id)
    REFERENCES warehouses(warehouse_id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
