-- Task 4: INSERT, UPDATE, DELETE and filtering
USE bank_branch_accounts;

-- INSERT one new customer and account.
INSERT INTO customers (customer_name, address, email)
VALUES ('Test Customer','101 Sample Road','test.customer@example.com');

INSERT INTO accounts
(account_number, account_type, branch_id, manager_id, balance, opened_date)
VALUES ('1000000099','SAVINGS',1,1,35000.00,CURRENT_DATE);

SET @new_account_id = LAST_INSERT_ID();

INSERT INTO customer_accounts (customer_id, account_id, holder_role)
SELECT customer_id, @new_account_id, 'PRIMARY'
FROM customers
WHERE email = 'test.customer@example.com';

-- UPDATE example.
UPDATE accounts
SET balance = 39000.00
WHERE account_number = '1000000099';

-- Find accounts opened in the last quarter with balance above 30000.
-- This uses a rolling three-month window from today's date.
SELECT
    a.account_number,
    a.account_type,
    a.balance,
    a.opened_date,
    b.branch_name,
    c.customer_name,
    rm.manager_name
FROM accounts a
JOIN branches b ON b.branch_id = a.branch_id
JOIN relationship_managers rm ON rm.manager_id = a.manager_id
JOIN customer_accounts ca ON ca.account_id = a.account_id
JOIN customers c ON c.customer_id = ca.customer_id
WHERE a.opened_date >= DATE_SUB(CURRENT_DATE, INTERVAL 3 MONTH)
  AND a.opened_date <= CURRENT_DATE
  AND a.balance > 30000
  AND a.account_type IN ('SAVINGS', 'CURRENT', 'SALARY')
  AND (b.branch_name LIKE '%Branch%' OR c.customer_name LIKE 'A%')
  AND a.balance BETWEEN 30000 AND 200000
ORDER BY a.opened_date DESC;

-- DELETE example: remove the test account mapping, account and customer.
DELETE FROM customer_accounts
WHERE account_id = (SELECT account_id FROM accounts WHERE account_number = '1000000099');

DELETE FROM accounts WHERE account_number = '1000000099';
DELETE FROM customers WHERE email = 'test.customer@example.com';
