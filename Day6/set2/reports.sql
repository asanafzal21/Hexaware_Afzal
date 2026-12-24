-- Set 2 - Insurance Policy Reporting
-- Name:
-- Date:
--
-- Tables used:
-- customers, products, agents, policies, premiums and claims
--
-- Note:
-- This file is written for MySQL 8.0.
-- Change the database name below to your database name.

-- USE insurance_db;


-- TASK 1: Policies that will expire in the next 30 days

SELECT
    p.policy_id,
    p.policy_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    pr.product_name,
    p.end_date,
    DATEDIFF(p.end_date, CURDATE()) AS days_left
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id
INNER JOIN products pr
    ON p.product_id = pr.product_id
WHERE p.status = 'ACTIVE'
  AND p.end_date BETWEEN CURDATE()
  AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY p.end_date;


-- TASK 2: Find the premium details for each product

SELECT
    pr.product_name,
    COUNT(DISTINCT p.policy_id) AS total_policies,
    SUM(pm.premium_amount) AS total_premium,
    AVG(pm.premium_amount) AS average_premium
FROM products pr
LEFT JOIN policies p
    ON pr.product_id = p.product_id
LEFT JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;


-- TASK 3: Customers having more than one active policy

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'ACTIVE'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(p.policy_id) > 1;


-- TASK 4: Calculate claim ratio for each product
-- Claim ratio = (Total claims / Total premium) * 100

WITH premium_total AS (
    SELECT
        p.product_id,
        SUM(pm.premium_amount) AS total_premium
    FROM policies p
    INNER JOIN premiums pm
        ON p.policy_id = pm.policy_id
    GROUP BY p.product_id
),
claim_total AS (
    SELECT
        p.product_id,
        SUM(cl.claim_amount) AS total_claims
    FROM policies p
    INNER JOIN claims cl
        ON p.policy_id = cl.policy_id
    GROUP BY p.product_id
)
SELECT
    pr.product_name,
    COALESCE(pt.total_premium, 0) AS total_premium,
    COALESCE(ct.total_claims, 0) AS total_claims,
    CASE
        WHEN COALESCE(pt.total_premium, 0) = 0 THEN NULL
        ELSE ROUND((COALESCE(ct.total_claims, 0) / pt.total_premium) * 100, 2)
    END AS claim_ratio
FROM products pr
LEFT JOIN premium_total pt
    ON pr.product_id = pt.product_id
LEFT JOIN claim_total ct
    ON pr.product_id = ct.product_id;


-- TASK 5: Find policies that do not have any claims

SELECT
    p.policy_id,
    p.policy_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    pr.product_name
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id
INNER JOIN products pr
    ON p.product_id = pr.product_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;


-- TASK 6: Average premium based on customer age group

WITH age_group AS (
    SELECT '18-30' AS age_band, 18 AS min_age, 30 AS max_age
    UNION ALL
    SELECT '31-45', 31, 45
    UNION ALL
    SELECT '46-60', 46, 60
    UNION ALL
    SELECT '61+', 61, 150
),
customer_age AS (
    SELECT
        customer_id,
        TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age
    FROM customers
)
SELECT
    ag.age_band,
    AVG(pm.premium_amount) AS average_premium
FROM age_group ag
CROSS JOIN customer_age ca
LEFT JOIN policies p
    ON ca.customer_id = p.customer_id
LEFT JOIN premiums pm
    ON p.policy_id = pm.policy_id
WHERE ca.age BETWEEN ag.min_age AND ag.max_age
GROUP BY ag.age_band, ag.min_age
ORDER BY ag.min_age;


-- TASK 7: Count the number of new policies month-wise

SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
    COUNT(*) AS new_policies
FROM policies
WHERE start_date IS NOT NULL
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;


-- TASK 8: Find the top 5 agents based on total premium

SELECT
    a.agent_id,
    a.agent_name,
    SUM(pm.premium_amount) AS total_premium
FROM agents a
INNER JOIN policies p
    ON a.agent_id = p.agent_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;


-- TASK 2 (STRING FUNCTIONS): Display masked policy numbers
-- Example: POL12345678 becomes POL*****5678

SELECT
    policy_id,
    CONCAT(
        SUBSTRING(policy_number, 1, 3),
        '*****',
        SUBSTRING(policy_number, -4)
    ) AS masked_policy_number
FROM policies;


-- TASK 3: Products having claim ratio greater than 60%
-- GROUP BY is used to group records product-wise.
-- HAVING is used to filter the grouped result.

WITH premium_total AS (
    SELECT
        p.product_id,
        SUM(pm.premium_amount) AS total_premium
    FROM policies p
    INNER JOIN premiums pm
        ON p.policy_id = pm.policy_id
    GROUP BY p.product_id
),
claim_total AS (
    SELECT
        p.product_id,
        SUM(cl.claim_amount) AS total_claims
    FROM policies p
    INNER JOIN claims cl
        ON p.policy_id = cl.policy_id
    GROUP BY p.product_id
)
SELECT
    pr.product_name,
    pt.total_premium,
    COALESCE(ct.total_claims, 0) AS total_claims,
    ROUND((COALESCE(ct.total_claims, 0) / pt.total_premium) * 100, 2) AS claim_ratio
FROM products pr
INNER JOIN premium_total pt
    ON pr.product_id = pt.product_id
LEFT JOIN claim_total ct
    ON pr.product_id = ct.product_id
WHERE pt.total_premium > 0
GROUP BY pr.product_id, pr.product_name, pt.total_premium, ct.total_claims
HAVING (COALESCE(ct.total_claims, 0) / pt.total_premium) * 100 > 60;
