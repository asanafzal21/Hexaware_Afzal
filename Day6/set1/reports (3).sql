-- Set 1 - Retail Sales Reporting
-- Name:
-- Date:
--
-- Tables used: orders, order_items, customers and products
-- Written for MySQL 8.0.
--
-- Assumed columns:
-- orders: order_id, customer_id, order_date, payment_status
-- order_items: order_item_id, order_id, product_id, quantity, unit_price
-- customers: customer_id, first_name, last_name, city
-- products: product_id, product_name, category
--
-- Change the database name and column names if your database is different.

-- USE retail_db;


-- TASK 1: Top 5 products by revenue

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- TASK 2: Month-wise sales

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- TASK 3: Customers who placed more than 3 orders

SELECT
    c.customer_id,
    CONCAT(UPPER(c.first_name), ' ', UPPER(c.last_name)) AS customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 3
ORDER BY total_orders DESC;


-- TASK 4: Average basket value per city
-- Basket value means the total value of an order.
-- First calculate each order value, then find the city average.

SELECT
    c.city,
    ROUND(AVG(order_values.order_total), 2) AS average_basket_value
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_values
    ON o.order_id = order_values.order_id
GROUP BY c.city
ORDER BY average_basket_value DESC;


-- TASK 5: Orders without payment
-- Assumption: payment_status is stored in orders.
-- NULL or a status other than 'PAID' is treated as not paid.

SELECT
    o.order_id,
    CONCAT(UPPER(c.first_name), ' ', UPPER(c.last_name)) AS customer_name,
    o.order_date,
    o.payment_status
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.payment_status IS NULL
   OR o.payment_status <> 'PAID'
ORDER BY o.order_date;


-- TASK 6: Customers who have not placed any orders

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- TASK 7: Product-category revenue share

SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100 /
        NULLIF((
            SELECT SUM(oi2.quantity * oi2.unit_price)
            FROM order_items oi2
        ), 0),
        2
    ) AS revenue_share_percent
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- TASK 8: Day with the highest sales

SELECT
    DATE(o.order_date) AS sales_day,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE(o.order_date)
ORDER BY total_sales DESC
LIMIT 1;


-- TASK 2: Customer-friendly output using string, date and math functions

SELECT
    o.order_id,
    CONCAT(UPPER(c.first_name), ' ', UPPER(c.last_name)) AS customer_name,
    DATE_FORMAT(o.order_date, '%d-%m-%Y') AS formatted_order_date,
    DATEDIFF(CURDATE(), DATE(o.order_date)) AS days_since_order,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_total
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date
ORDER BY o.order_date DESC;


-- TASK 3: Demonstrate NULL behaviour in COUNT(*), COUNT(column), SUM and AVG
-- LEFT JOIN keeps customers even when they do not have an order.
-- For a customer without orders, COUNT(*) is 1 because the left row remains,
-- but COUNT(o.order_id) is 0 because order_id is NULL.

SELECT
    c.customer_id,
    c.first_name,
    COUNT(*) AS count_star,
    COUNT(o.order_id) AS count_order_id,
    SUM(o.order_id) AS sum_order_id,
    AVG(o.order_id) AS avg_order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name
ORDER BY c.customer_id;


-- TASK 4: WHERE and HAVING example
-- WHERE filters individual orders before grouping.
-- HAVING filters customer groups after COUNT is calculated.
-- This query counts orders placed from the start of the current year
-- and displays customers with more than 3 such orders.

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS order_count
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_date >= MAKEDATE(YEAR(CURDATE()), 1)
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 3
ORDER BY order_count DESC;
