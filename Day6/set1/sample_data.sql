CREATE DATABASE IF NOT EXISTS retail_sales_reporting;
USE retail_sales_reporting;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY, customer_name VARCHAR(100) NOT NULL,
 city VARCHAR(80) NOT NULL, email VARCHAR(120)
);
CREATE TABLE products (
 product_id INT PRIMARY KEY, product_name VARCHAR(100) NOT NULL,
 category VARCHAR(80) NOT NULL, unit_price DECIMAL(10,2) NOT NULL
);
CREATE TABLE orders (
 order_id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL,
 payment_status VARCHAR(20),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
 order_item_id INT PRIMARY KEY, order_id INT NOT NULL, product_id INT NOT NULL,
 quantity INT NOT NULL, unit_price DECIMAL(10,2) NOT NULL,
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Arun Kumar','Madurai','arun@example.com'),
(2,'Priya S','Chennai','priya@example.com'),
(3,'Rahul M','Madurai','rahul@example.com'),
(4,'Divya R','Coimbatore','divya@example.com'),
(5,'Kavin P','Chennai','kavin@example.com'),
(6,'Nisha V','Tirunelveli','nisha@example.com');

INSERT INTO products VALUES
(101,'Laptop','Electronics',50000),(102,'Phone','Electronics',20000),
(103,'Chair','Furniture',5000),(104,'Desk','Furniture',8000),
(105,'Notebook','Stationery',100);

INSERT INTO orders VALUES
(1001,1,'2026-01-05','PAID'),(1002,1,'2026-01-20',NULL),
(1003,2,'2026-01-21','PAID'),(1004,2,'2026-02-02','PAID'),
(1005,2,'2026-02-15','PENDING'),(1006,3,'2026-02-18','PAID'),
(1007,4,'2026-03-01',NULL),(1008,4,'2026-03-10','PAID');

INSERT INTO order_items VALUES
(1,1001,101,1,50000),(2,1001,105,5,100),
(3,1002,102,1,20000),(4,1003,103,2,5000),(5,1003,105,10,100),
(6,1004,101,1,50000),(7,1004,104,1,8000),
(8,1005,102,2,20000),(9,1006,104,2,8000),
(10,1007,103,1,5000),(11,1008,101,1,50000),(12,1008,105,20,100);
