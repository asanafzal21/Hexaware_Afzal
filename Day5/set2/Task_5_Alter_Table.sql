-- Task 5: ALTER TABLE operations
USE bank_branch_accounts;

-- 1. Add KYC status with a default for existing and new rows.
ALTER TABLE customers
ADD COLUMN kyc_status VARCHAR(15) NOT NULL DEFAULT 'PENDING';

-- Verify the new column and default values.
DESCRIBE customers;
SELECT customer_id, customer_name, kyc_status FROM customers;

-- 2. Rename a table.
RENAME TABLE relationship_managers TO bank_relationship_managers;

-- Verify renamed table.
SHOW TABLES;
DESCRIBE bank_relationship_managers;

-- 3. Drop a constraint.
-- Remove the UNIQUE constraint on customer email.
ALTER TABLE customers
DROP INDEX uq_customer_email;

-- Verify indexes after dropping the unique constraint.
SHOW INDEX FROM customers;

-- Effects:
-- ADD COLUMN: customers gains kyc_status; existing rows receive PENDING.
-- RENAME TABLE: relationship_managers becomes bank_relationship_managers.
-- DROP INDEX: email is no longer required to be unique.
-- Note: MySQL implements a UNIQUE constraint as a unique index, so DROP INDEX
--       is used to remove the named UNIQUE constraint.
