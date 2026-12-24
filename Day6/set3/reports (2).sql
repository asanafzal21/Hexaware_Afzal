-- Set 3 - Telecom Usage and Billing
-- Name:
-- Date:
--
-- Tables used:
-- subscribers, plans, call_records and invoices
-- Written for MySQL 8.0.
--
-- Change the database name below before running the file.

-- USE telecom_db;


-- TASK 1: Total call minutes per plan

SELECT
    pl.plan_id,
    pl.plan_name,
    ROUND(SUM(cr.call_duration_seconds) / 60, 2) AS total_call_minutes
FROM plans pl
INNER JOIN subscribers s
    ON pl.plan_id = s.plan_id
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY total_call_minutes DESC;


-- TASK 2: Subscribers who have used more data than their plan limit
-- data_used_mb is converted into GB before comparing.

SELECT
    s.subscriber_id,
    s.subscriber_name,
    pl.plan_name,
    s.data_limit_gb,
    ROUND(SUM(cr.data_used_mb) / 1024, 2) AS data_used_gb
FROM subscribers s
INNER JOIN plans pl
    ON s.plan_id = pl.plan_id
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    pl.plan_name,
    s.data_limit_gb
HAVING SUM(cr.data_used_mb) / 1024 > s.data_limit_gb
ORDER BY data_used_gb DESC;


-- TASK 3: Month-wise revenue

SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS invoice_month,
    SUM(invoice_amount) AS total_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY invoice_month;


-- TASK 4: Invoices overdue by more than 15 days
-- DATEDIFF checks how many days have passed after the due date.
-- Only unpaid invoices are included.

SELECT
    invoice_id,
    CONCAT(
        'INV-',
        DATE_FORMAT(invoice_date, '%Y%m'),
        '-',
        LPAD(invoice_id, 6, '0')
    ) AS formatted_invoice_number,
    subscriber_id,
    invoice_amount,
    due_date,
    DATEDIFF(CURDATE(), due_date) AS days_overdue,
    CASE
        WHEN paid_date IS NOT NULL THEN 'Paid'
        WHEN DATEDIFF(CURDATE(), due_date) > 15 THEN 'Overdue'
        ELSE 'Not overdue'
    END AS due_status
FROM invoices
WHERE paid_date IS NULL
  AND DATEDIFF(CURDATE(), due_date) > 15
ORDER BY due_date;


-- TASK 5: Subscribers who have no usage records

SELECT
    s.subscriber_id,
    s.subscriber_name,
    pl.plan_name
FROM subscribers s
LEFT JOIN plans pl
    ON s.plan_id = pl.plan_id
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
WHERE cr.call_id IS NULL;


-- TASK 6: ARPU (Average Revenue Per User) by circle
-- ARPU = total invoice revenue / number of subscribers in that circle.

SELECT
    s.circle,
    SUM(i.invoice_amount) AS total_revenue,
    COUNT(DISTINCT s.subscriber_id) AS total_subscribers,
    ROUND(
        SUM(i.invoice_amount) / NULLIF(COUNT(DISTINCT s.subscriber_id), 0),
        2
    ) AS arpu
FROM subscribers s
LEFT JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;


-- TASK 7: Plan popularity
-- Popularity is measured by the number of subscribers on each plan.

SELECT
    pl.plan_id,
    pl.plan_name,
    COUNT(s.subscriber_id) AS subscriber_count
FROM plans pl
LEFT JOIN subscribers s
    ON pl.plan_id = s.plan_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY subscriber_count DESC;


-- TASK 8: Top 10 subscribers by data usage

SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle,
    ROUND(SUM(cr.data_used_mb) / 1024, 2) AS total_data_used_gb
FROM subscribers s
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, s.circle
ORDER BY total_data_used_gb DESC
LIMIT 10;


-- TASK 2: Format invoice numbers using string and date functions
-- Example format: INV-202612-000125

SELECT
    invoice_id,
    CONCAT(
        'INV-',
        DATE_FORMAT(invoice_date, '%Y%m'),
        '-',
        LPAD(invoice_id, 6, '0')
    ) AS formatted_invoice_number,
    SUBSTRING(invoice_number, 1, 4) AS invoice_prefix
FROM invoices;


-- TASK 3: See how NULL affects SUM and AVG
-- A subscriber with no call records gets NULL values after a LEFT JOIN.

SELECT
    s.subscriber_id,
    s.subscriber_name,
    SUM(cr.data_used_mb) AS sum_without_coalesce,
    AVG(cr.data_used_mb) AS average_without_coalesce,
    COALESCE(SUM(cr.data_used_mb), 0) AS sum_with_coalesce,
    COALESCE(AVG(cr.data_used_mb), 0) AS average_with_coalesce
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY s.subscriber_id;


-- TASK 4: Revenue per plan and circle
-- JOIN connects subscribers with plans and invoices.
-- GROUP BY gives one result for each plan and circle.

SELECT
    pl.plan_name,
    s.circle,
    SUM(i.invoice_amount) AS total_revenue,
    COUNT(DISTINCT s.subscriber_id) AS subscriber_count,
    ROUND(AVG(i.invoice_amount), 2) AS average_invoice_amount
FROM subscribers s
INNER JOIN plans pl
    ON s.plan_id = pl.plan_id
INNER JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
GROUP BY pl.plan_id, pl.plan_name, s.circle
ORDER BY total_revenue DESC;
