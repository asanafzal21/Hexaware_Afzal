

DROP DATABASE IF EXISTS RetailReturnsDB;
CREATE DATABASE RetailReturnsDB;
USE RetailReturnsDB;

-- =========================================================
-- 1. CREATE TABLES
-- =========================================================

CREATE TABLE Stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    city VARCHAR(60) NOT NULL
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    store_id INT NOT NULL,
    manager_id INT NULL,
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(60) NOT NULL
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    sale_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);

CREATE TABLE Sale_Items (
    sale_item_id INT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES Sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Returns (
    return_id INT PRIMARY KEY,
    sale_item_id INT NOT NULL,
    return_date DATE NOT NULL,
    return_quantity INT NOT NULL,
    return_reason VARCHAR(150),
    FOREIGN KEY (sale_item_id) REFERENCES Sale_Items(sale_item_id)
);

CREATE TABLE Refunds (
    refund_id INT PRIMARY KEY,
    return_id INT NOT NULL,
    refund_date DATE NOT NULL,
    refund_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (return_id) REFERENCES Returns(return_id)
);

-- =========================================================
-- 2. INSERT SAMPLE DATA
-- =========================================================

INSERT INTO Stores VALUES
(1, 'Madurai Central', 'South', 'Madurai'),
(2, 'Chennai Mall', 'South', 'Chennai'),
(3, 'Coimbatore Plaza', 'South', 'Coimbatore'),
(4, 'Bengaluru City', 'West', 'Bengaluru'),
(5, 'Mumbai Market', 'West', 'Mumbai'),
(6, 'Salem Point', 'South', 'Salem');

-- Insert managers before their reporting employees.
INSERT INTO Employees VALUES
(201, 'Ravi Manager', 1, NULL),
(202, 'Meena Manager', 2, NULL),
(203, 'Arun Manager', 3, NULL),
(204, 'Kiran Manager', 4, NULL),
(205, 'Priya Manager', 5, NULL),
(206, 'Vijay Manager', 6, NULL),
(207, 'Anu Sales', 1, 201),
(208, 'Bala Sales', 1, 201),
(209, 'Divya Sales', 2, 202),
(210, 'Gokul Sales', 3, 203),
(211, 'Nisha Sales', 4, 204),
(212, 'Suresh Sales', 5, 205);

INSERT INTO Customers VALUES
(101, 'Asha', 'asha@example.com'),
(102, 'Bharath', 'bharath@example.com'),
(103, 'Charan', 'charan@example.com'),
(104, 'Deepa', 'deepa@example.com'),
(105, 'Ezhil', 'ezhil@example.com'),
(106, 'Farah', 'farah@example.com'),
(107, 'Gowtham', 'gowtham@example.com');

INSERT INTO Products VALUES
(301, 'Wireless Mouse', 'Electronics'),
(302, 'Keyboard', 'Electronics'),
(303, 'Office Chair', 'Furniture'),
(304, 'Water Bottle', 'Lifestyle'),
(305, 'USB Cable', 'Electronics'),
(306, 'Desk Lamp', 'Home');

INSERT INTO Sales VALUES
(5001, 101, 1, '2026-11-01'),
(5002, 102, 1, '2026-11-03'),
(5003, 103, 2, '2026-11-05'),
(5004, 104, 2, '2026-11-08'),
(5005, 105, 3, '2026-11-10'),
(5006, 106, 3, '2026-11-12'),
(5007, 101, 4, '2026-11-15'),
(5008, 107, 5, '2026-11-18'),
(5009, 102, 5, '2026-11-20'),
(5010, 103, 1, '2026-11-22'),
(5011, 104, 6, '2026-11-24');

-- Sale item quantities form the denominator for product return rate.
INSERT INTO Sale_Items VALUES
(1, 5001, 301, 10, 500.00),
(2, 5002, 301, 10, 500.00),
(3, 5003, 302, 20, 800.00),
(4, 5004, 302, 10, 800.00),
(5, 5005, 303, 10, 4500.00),
(6, 5006, 303, 10, 4500.00),
(7, 5007, 304, 20, 250.00),
(8, 5008, 305, 10, 150.00),
(9, 5009, 305, 10, 150.00),
(10, 5010, 306, 10, 1200.00),
(11, 5011, 304, 10, 250.00),
(12, 5001, 302, 5, 800.00);

INSERT INTO Returns VALUES
(7001, 1, '2026-11-10', 2, 'Damaged'),
(7002, 2, '2026-11-12', 1, 'Not working'),
(7003, 3, '2026-11-14', 1, 'Wrong item'),
(7004, 5, '2026-11-18', 2, 'Damaged'),
(7005, 7, '2026-11-20', 3, 'Changed mind'),
(7006, 8, '2026-11-22', 1, 'Defective'),
(7007, 10, '2026-11-25', 1, 'Damaged'),
(7008, 12, '2026-11-26', 1, 'Wrong item');

INSERT INTO Refunds VALUES
(9001, 7001, '2026-11-11', 1000.00),
(9002, 7002, '2026-11-13', 500.00),
(9003, 7004, '2026-11-19', 9000.00),
(9004, 7005, '2026-11-21', 750.00),
(9005, 7007, '2026-11-26', 1200.00);
-- Returns 7003, 7006 and 7008 intentionally have no refund.

-- =========================================================
-- TASK 1 - TEN JOIN REPORT QUERIES
-- =========================================================

-- Q1. Products with a return rate greater than 10 percent.
-- Return rate = returned quantity / sold quantity * 100.
SELECT p.product_id, p.product_name,
       SUM(si.quantity) AS quantity_sold,
       COALESCE(SUM(r.return_quantity), 0) AS quantity_returned,
       ROUND(COALESCE(SUM(r.return_quantity), 0) * 100.0 /
             NULLIF(SUM(si.quantity), 0), 2) AS return_rate_percent
FROM Products p
JOIN Sale_Items si ON p.product_id = si.product_id
LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
GROUP BY p.product_id, p.product_name
HAVING return_rate_percent > 10;

-- Q2. Customers who have made returns but have received no refund.
SELECT DISTINCT c.customer_id, c.customer_name
FROM Customers c
JOIN Sales s ON c.customer_id = s.customer_id
JOIN Sale_Items si ON s.sale_id = si.sale_id
JOIN Returns r ON si.sale_item_id = r.sale_item_id
LEFT JOIN Refunds f ON r.return_id = f.return_id
WHERE f.refund_id IS NULL;

-- Q3. Stores ranked by total refund value (highest first).
SELECT st.store_id, st.store_name, st.region,
       COALESCE(SUM(f.refund_amount), 0) AS total_refund_value
FROM Stores st
LEFT JOIN Sales s ON st.store_id = s.store_id
LEFT JOIN Sale_Items si ON s.sale_id = si.sale_id
LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
LEFT JOIN Refunds f ON r.return_id = f.return_id
GROUP BY st.store_id, st.store_name, st.region
ORDER BY total_refund_value DESC;

-- Q4. Employees and their managers (self join).
SELECT e.employee_id, e.employee_name,
       m.employee_name AS manager_name,
       st.store_name
FROM Employees e
LEFT JOIN Employees m ON e.manager_id = m.employee_id
JOIN Stores st ON e.store_id = st.store_id
ORDER BY st.store_id, e.employee_id;

-- Q5. Show each return with product, customer and store details.
SELECT r.return_id, p.product_name, c.customer_name,
       st.store_name, r.return_quantity, r.return_date, r.return_reason
FROM Returns r
JOIN Sale_Items si ON r.sale_item_id = si.sale_item_id
JOIN Products p ON si.product_id = p.product_id
JOIN Sales s ON si.sale_id = s.sale_id
JOIN Customers c ON s.customer_id = c.customer_id
JOIN Stores st ON s.store_id = st.store_id;

-- Q6. List all stores and their sales, including stores without sales.
SELECT st.store_id, st.store_name, s.sale_id, s.sale_date
FROM Stores st
LEFT JOIN Sales s ON st.store_id = s.store_id
ORDER BY st.store_id, s.sale_id;

-- Q7. List all products and any returns against them, including products never returned.
SELECT p.product_id, p.product_name, r.return_id, r.return_quantity
FROM Products p
LEFT JOIN Sale_Items si ON p.product_id = si.product_id
LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
ORDER BY p.product_id, r.return_id;

-- Q8. Show refund transactions with the related return, product and store.
SELECT f.refund_id, f.refund_date, f.refund_amount,
       r.return_id, p.product_name, st.store_name
FROM Refunds f
JOIN Returns r ON f.return_id = r.return_id
JOIN Sale_Items si ON r.sale_item_id = si.sale_item_id
JOIN Products p ON si.product_id = p.product_id
JOIN Sales s ON si.sale_id = s.sale_id
JOIN Stores st ON s.store_id = st.store_id;

-- Q9. Count returns by store, including stores with zero returns.
SELECT st.store_id, st.store_name,
       COUNT(r.return_id) AS total_returns
FROM Stores st
LEFT JOIN Sales s ON st.store_id = s.store_id
LEFT JOIN Sale_Items si ON s.sale_id = si.sale_id
LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
GROUP BY st.store_id, st.store_name
ORDER BY st.store_id;

-- Q10. Find customers, their returned products and refund status.
SELECT c.customer_id, c.customer_name, p.product_name,
       r.return_id,
       CASE WHEN f.refund_id IS NULL THEN 'Refund Pending'
            ELSE 'Refund Issued' END AS refund_status,
       f.refund_amount
FROM Customers c
JOIN Sales s ON c.customer_id = s.customer_id
JOIN Sale_Items si ON s.sale_id = si.sale_id
JOIN Products p ON si.product_id = p.product_id
JOIN Returns r ON si.sale_item_id = r.sale_item_id
LEFT JOIN Refunds f ON r.return_id = f.return_id
ORDER BY c.customer_id, r.return_id;

-- =========================================================
-- TASK 2 - NULL PITFALL: NOT IN AND NOT EXISTS
-- =========================================================

-- Q11A. NULL PITFALL:
-- The manager_id subquery contains NULL for top-level managers.
-- NOT IN becomes UNKNOWN for comparisons when the subquery contains NULL,
-- so this query returns no rows (even though some employees are not managers).
SELECT e.employee_id, e.employee_name
FROM Employees e
WHERE e.employee_id NOT IN (
    SELECT manager_id
    FROM Employees
);

-- Q11B. CORRECT VERSION:
-- NOT EXISTS safely checks that no employee reports to this employee.
SELECT e.employee_id, e.employee_name
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees report
    WHERE report.manager_id = e.employee_id
);

-- Alternative NOT IN fix: exclude NULL from the subquery.
SELECT e.employee_id, e.employee_name
FROM Employees e
WHERE e.employee_id NOT IN (
    SELECT manager_id
    FROM Employees
    WHERE manager_id IS NOT NULL
);

-- =========================================================
-- TASK 3 - ANY AND ALL: STORE REFUND COMPARISONS IN EACH REGION
-- =========================================================

-- Q12. Stores whose refund total is greater than ANY other store's
-- refund total in the same region (greater than at least one peer store).
WITH StoreRefunds AS (
    SELECT st.store_id, st.store_name, st.region,
           COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM Stores st
    LEFT JOIN Sales s ON st.store_id = s.store_id
    LEFT JOIN Sale_Items si ON s.sale_id = si.sale_id
    LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
    LEFT JOIN Refunds f ON r.return_id = f.return_id
    GROUP BY st.store_id, st.store_name, st.region
)
SELECT sr.store_id, sr.store_name, sr.region, sr.total_refund
FROM StoreRefunds sr
WHERE sr.total_refund > ANY (
    SELECT peer.total_refund
    FROM StoreRefunds peer
    WHERE peer.region = sr.region
      AND peer.store_id <> sr.store_id
);

-- Q13. Stores whose refund total is greater than ALL other stores'
-- refund totals in the same region (greater than every peer store).
WITH StoreRefunds AS (
    SELECT st.store_id, st.store_name, st.region,
           COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM Stores st
    LEFT JOIN Sales s ON st.store_id = s.store_id
    LEFT JOIN Sale_Items si ON s.sale_id = si.sale_id
    LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
    LEFT JOIN Refunds f ON r.return_id = f.return_id
    GROUP BY st.store_id, st.store_name, st.region
)
SELECT sr.store_id, sr.store_name, sr.region, sr.total_refund
FROM StoreRefunds sr
WHERE sr.total_refund > ALL (
    SELECT peer.total_refund
    FROM StoreRefunds peer
    WHERE peer.region = sr.region
      AND peer.store_id <> sr.store_id
);

-- =========================================================
-- TASK 4 - TWO NESTED SUBQUERIES + EXPECTED RESULTS
-- =========================================================

-- Q14. Find products whose returned quantity is above the average
-- returned quantity per product.
SELECT p.product_id, p.product_name,
       COALESCE(SUM(r.return_quantity), 0) AS returned_quantity
FROM Products p
LEFT JOIN Sale_Items si ON p.product_id = si.product_id
LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
GROUP BY p.product_id, p.product_name
HAVING returned_quantity > (
    SELECT AVG(product_return_total)
    FROM (
        SELECT p2.product_id,
               COALESCE(SUM(r2.return_quantity), 0) AS product_return_total
        FROM Products p2
        LEFT JOIN Sale_Items si2 ON p2.product_id = si2.product_id
        LEFT JOIN Returns r2 ON si2.sale_item_id = r2.sale_item_id
        GROUP BY p2.product_id
    ) AS product_totals
);

-- Expected result for Q14:
-- Wireless Mouse | 3
-- Keyboard       | 2
-- Office Chair   | 2
-- Water Bottle   | 3
-- USB Cable      | 1
-- Desk Lamp      | 1
-- Average returned quantity = 12 / 6 = 2.
-- Since the condition is strictly greater than 2, expected rows:
-- Wireless Mouse | 3
-- Water Bottle   | 3

-- Q15. Find stores whose refund total is above the average store refund.
SELECT st.store_id, st.store_name,
       COALESCE(SUM(f.refund_amount), 0) AS total_refund
FROM Stores st
LEFT JOIN Sales s ON st.store_id = s.store_id
LEFT JOIN Sale_Items si ON s.sale_id = si.sale_id
LEFT JOIN Returns r ON si.sale_item_id = r.sale_item_id
LEFT JOIN Refunds f ON r.return_id = f.return_id
GROUP BY st.store_id, st.store_name
HAVING total_refund > (
    SELECT AVG(store_refund)
    FROM (
        SELECT st2.store_id,
               COALESCE(SUM(f2.refund_amount), 0) AS store_refund
        FROM Stores st2
        LEFT JOIN Sales s2 ON st2.store_id = s2.store_id
        LEFT JOIN Sale_Items si2 ON s2.sale_id = si2.sale_id
        LEFT JOIN Returns r2 ON si2.sale_item_id = r2.sale_item_id
        LEFT JOIN Refunds f2 ON r2.return_id = f2.return_id
        GROUP BY st2.store_id
    ) AS store_totals
);




