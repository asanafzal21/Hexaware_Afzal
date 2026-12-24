USE retail_sales_reporting;

-- 1. Top 5 products by revenue
SELECT p.product_id,p.product_name,ROUND(SUM(oi.quantity*oi.unit_price),2) revenue
FROM products p JOIN order_items oi ON oi.product_id=p.product_id
GROUP BY p.product_id,p.product_name ORDER BY revenue DESC LIMIT 5;

-- 2. Month-wise sales
SELECT DATE_FORMAT(o.order_date,'%Y-%m') sales_month,
 ROUND(SUM(oi.quantity*oi.unit_price),2) monthly_sales
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m') ORDER BY sales_month;

-- 3. Customers with more than three orders (HAVING)
SELECT c.customer_id,c.customer_name,COUNT(o.order_id) order_count
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(o.order_id)>3;

-- 4. Average basket value per city (average of individual order totals)
SELECT c.city,ROUND(AVG(t.order_value),2) average_basket_value
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
JOIN (SELECT order_id,SUM(quantity*unit_price) order_value
      FROM order_items GROUP BY order_id) t ON t.order_id=o.order_id
GROUP BY c.city ORDER BY c.city;

-- 5. Orders without payment (NULL or non-PAID)
SELECT o.order_id,c.customer_name,o.order_date,o.payment_status
FROM orders o JOIN customers c ON c.customer_id=o.customer_id
LEFT JOIN order_items oi ON oi.order_id=o.order_id
WHERE o.payment_status IS NULL OR o.payment_status<>'PAID'
GROUP BY o.order_id,c.customer_name,o.order_date,o.payment_status
ORDER BY o.order_id;

-- 6. Customers with no orders
SELECT c.customer_id,c.customer_name,c.city
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id
WHERE o.order_id IS NULL ORDER BY c.customer_id;

-- 7. Product-category revenue share
SELECT p.category,ROUND(SUM(oi.quantity*oi.unit_price),2) category_revenue,
 ROUND(100*SUM(oi.quantity*oi.unit_price)/
       (SELECT SUM(quantity*unit_price) FROM order_items),2) revenue_share_percent
FROM products p JOIN order_items oi ON oi.product_id=p.product_id
GROUP BY p.category ORDER BY category_revenue DESC;

-- 8. Day with highest sales
SELECT o.order_date,ROUND(SUM(oi.quantity*oi.unit_price),2) daily_sales
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
GROUP BY o.order_date ORDER BY daily_sales DESC LIMIT 1;

-- TASK 2: customer-friendly columns using required functions
SELECT c.customer_id,UPPER(c.customer_name) customer_name_upper,
 CONCAT(c.customer_name,' - ',c.city) customer_and_city,
 DATE_FORMAT(o.order_date,'%d-%b-%Y') formatted_order_date,
 DATEDIFF(CURRENT_DATE,o.order_date) days_since_order,
 ROUND(SUM(oi.quantity*oi.unit_price),2) order_total
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
JOIN order_items oi ON oi.order_id=o.order_id
GROUP BY c.customer_id,c.customer_name,c.city,o.order_id,o.order_date
ORDER BY o.order_date,o.order_id;

-- TASK 3: NULL behaviour of COUNT(*), COUNT(column), SUM and AVG
SELECT COUNT(*) total_rows,COUNT(amount) non_null_amounts,
 SUM(amount) sum_ignoring_null,ROUND(AVG(amount),2) average_ignoring_null
FROM (SELECT 100.00 amount UNION ALL SELECT 200.00 UNION ALL SELECT NULL
      UNION ALL SELECT 300.00 UNION ALL SELECT 400.00) null_demo;

-- TASK 4: WHERE filters rows before grouping; HAVING filters groups after grouping
SELECT c.customer_id,c.customer_name,COUNT(o.order_id) order_count
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
WHERE o.order_date>='2026-01-01' AND o.order_date<'2027-01-01'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(o.order_id)>1;
