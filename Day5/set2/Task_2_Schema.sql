-- Task 2: Bank Branch Accounts schema (MySQL 8.0+)
CREATE DATABASE IF NOT EXISTS bank_branch_accounts;
USE bank_branch_accounts;

CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_address VARCHAR(200) NOT NULL,
    CONSTRAINT uq_branch_name UNIQUE (branch_name)
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    address VARCHAR(250) NOT NULL,
    email VARCHAR(150) NOT NULL,
    CONSTRAINT uq_customer_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE relationship_managers (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    manager_name VARCHAR(120) NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT uq_manager_branch UNIQUE (manager_id, branch_id),
    CONSTRAINT fk_manager_branch FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    branch_id INT NOT NULL,
    manager_id INT NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,
    CONSTRAINT uq_account_number UNIQUE (account_number),
    CONSTRAINT chk_account_balance CHECK (balance >= 0),
    CONSTRAINT chk_account_type CHECK
        (account_type IN ('SAVINGS', 'CURRENT', 'SALARY', 'FIXED_DEPOSIT')),
    CONSTRAINT fk_account_branch FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_account_manager_branch FOREIGN KEY (manager_id, branch_id)
        REFERENCES relationship_managers(manager_id, branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE customer_accounts (
    customer_id INT NOT NULL,
    account_id INT NOT NULL,
    holder_role VARCHAR(20) NOT NULL DEFAULT 'PRIMARY',
    PRIMARY KEY (customer_id, account_id),
    CONSTRAINT chk_holder_role CHECK (holder_role IN ('PRIMARY', 'JOINT')),
    CONSTRAINT fk_ca_customer FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ca_account FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Data type justification:
-- INT AUTO_INCREMENT: compact numeric surrogate identifiers.
-- VARCHAR: account numbers may contain leading zeroes or letters; names/addresses vary in length.
-- DATE: stores the account opening date without a time component.
-- DECIMAL(15,2): exact fixed-point storage for money; FLOAT/DOUBLE can introduce rounding errors.
-- CHECK constraints: prevent negative balances and unsupported account types.
