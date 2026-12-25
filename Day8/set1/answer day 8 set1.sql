

DROP DATABASE IF EXISTS BankTransferDB;
CREATE DATABASE BankTransferDB;
USE BankTransferDB;

-- =========================================================
-- DATABASE SETUP AND SAMPLE DATA
-- =========================================================

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    account_status ENUM('ACTIVE','BLOCKED') NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    transaction_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    transaction_type ENUM('DEBIT','CREDIT','FEE') NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    balance_after DECIMAL(12,2) NOT NULL,
    description VARCHAR(150),
    CONSTRAINT fk_transactions_account
        FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE FeeDetails (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    fee_amount DECIMAL(10,2) NOT NULL,
    fee_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(100),
    CONSTRAINT fk_fee_account
        FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
) ENGINE=InnoDB;

INSERT INTO Accounts VALUES
(1001, 'Arun', 50000.00, 'ACTIVE'),
(1002, 'Priya', 20000.00, 'ACTIVE'),
(1003, 'Rahul', 15000.00, 'BLOCKED'),
(1004, 'Meena', 8000.00, 'ACTIVE');

SELECT 'INITIAL ACCOUNT BALANCES' AS section;
SELECT * FROM Accounts ORDER BY account_id;

-- =========================================================
-- TASK 1 - ATOMIC FUNDS TRANSFER USING TRANSACTION/COMMIT
-- Validates amount, account status and sender balance.
-- FOR UPDATE locks both account rows during the transfer.
-- =========================================================

DROP PROCEDURE IF EXISTS transfer_money;
DELIMITER //

CREATE PROCEDURE transfer_money(
    IN p_sender INT,
    IN p_receiver INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_sender_balance DECIMAL(12,2);
    DECLARE v_sender_status VARCHAR(20);
    DECLARE v_receiver_status VARCHAR(20);
    DECLARE v_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Transfer amount must be greater than zero';
    END IF;

    IF p_sender = p_receiver THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Sender and receiver must be different accounts';
    END IF;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_count
    FROM Accounts
    WHERE account_id IN (p_sender, p_receiver)
    FOR UPDATE;

    IF v_count <> 2 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Sender or receiver account does not exist';
    END IF;

    SELECT balance, account_status
      INTO v_sender_balance, v_sender_status
    FROM Accounts
    WHERE account_id = p_sender
    FOR UPDATE;

    SELECT account_status INTO v_receiver_status
    FROM Accounts
    WHERE account_id = p_receiver
    FOR UPDATE;

    IF v_sender_status <> 'ACTIVE' OR v_receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Both accounts must be ACTIVE';
    END IF;

    IF v_sender_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient sender balance';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_sender;

    INSERT INTO Transactions
        (account_id, transaction_type, amount, balance_after, description)
    SELECT account_id, 'DEBIT', p_amount, balance, 'Funds transfer debit'
    FROM Accounts WHERE account_id = p_sender;

    UPDATE Accounts
    SET balance = balance + p_amount
    WHERE account_id = p_receiver;

    INSERT INTO Transactions
        (account_id, transaction_type, amount, balance_after, description)
    SELECT account_id, 'CREDIT', p_amount, balance, 'Funds transfer credit'
    FROM Accounts WHERE account_id = p_receiver;

    COMMIT;
    SELECT 'Transfer completed successfully' AS result;
END //

DELIMITER ;

-- Successful transfer: Arun sends 5,000 to Priya.
CALL transfer_money(1001, 1002, 5000.00);

SELECT 'TASK 1 - BALANCES AFTER SUCCESSFUL TRANSFER' AS section;
SELECT * FROM Accounts WHERE account_id IN (1001, 1002);


-- =========================================================
-- TASK 2 - DELIBERATE FAILURE AFTER DEBIT AND ROLLBACK
-- The procedure debits the sender, then deliberately raises
-- an error. The exception handler rolls back the transaction.
-- =========================================================

DROP PROCEDURE IF EXISTS demonstrate_failure;
DELIMITER //

CREATE PROCEDURE demonstrate_failure(
    IN p_sender INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_balance DECIMAL(12,2);
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Deliberate failure caught: transaction rolled back' AS result;
    END;

    START TRANSACTION;

    SELECT balance, account_status
      INTO v_balance, v_status
    FROM Accounts
    WHERE account_id = p_sender
    FOR UPDATE;

    IF v_status <> 'ACTIVE' OR v_balance < p_amount OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Account validation failed';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_sender;

    -- Deliberately generate an error after the debit.
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Simulated failure after debit';

    -- This statement is never reached.
    COMMIT;
END //

DELIMITER ;

SELECT 'TASK 2 - BALANCES BEFORE DELIBERATE FAILURE' AS section;
SELECT * FROM Accounts WHERE account_id IN (1001, 1002);

CALL demonstrate_failure(1001, 3000.00);

SELECT 'TASK 2 - BALANCES AFTER ROLLBACK (UNCHANGED)' AS section;
SELECT * FROM Accounts WHERE account_id IN (1001, 1002);


-- =========================================================
-- TASK 3 - SAVEPOINT: UNDO ONLY THE FEE, KEEP THE TRANSFER
-- FeeDetails is created before the transaction. The insert
-- after SAVEPOINT is rolled back; transfer updates remain.
-- =========================================================

START TRANSACTION;

-- Debit sender and credit receiver.
UPDATE Accounts
SET balance = balance - 2000.00
WHERE account_id = 1001
  AND account_status = 'ACTIVE'
  AND balance >= 2000.00;

-- Record the debit in the statement table.
INSERT INTO Transactions
    (account_id, transaction_type, amount, balance_after, description)
SELECT account_id, 'DEBIT', 2000.00, balance, 'Savepoint transfer debit'
FROM Accounts WHERE account_id = 1001;

UPDATE Accounts
SET balance = balance + 2000.00
WHERE account_id = 1002
  AND account_status = 'ACTIVE';

INSERT INTO Transactions
    (account_id, transaction_type, amount, balance_after, description)
SELECT account_id, 'CREDIT', 2000.00, balance, 'Savepoint transfer credit'
FROM Accounts WHERE account_id = 1002;

SAVEPOINT before_fee;

-- Fee posting step.
INSERT INTO FeeDetails (account_id, fee_amount, description)
VALUES (1001, 25.00, 'Transfer processing fee');

-- Undo only the fee insertion; retain the transfer.
ROLLBACK TO SAVEPOINT before_fee;

COMMIT;

SELECT 'TASK 3 - TRANSFER RETAINED, FEE INSERT UNDONE' AS section;
SELECT * FROM Accounts WHERE account_id IN (1001, 1002);
SELECT * FROM FeeDetails;
SELECT * FROM Transactions ORDER BY transaction_id;


-- =========================================================
-- TASK 4 - MONTHLY STATEMENT USING CTE, ROW_NUMBER AND LAG
-- Shows each transaction and the previous recorded balance.
-- =========================================================

WITH MonthlyStatement AS (
    SELECT
        transaction_id,
        account_id,
        transaction_time,
        transaction_type,
        amount,
        balance_after,
        description
    FROM Transactions
    WHERE account_id = 1001
      AND transaction_time >= '2026-12-01 00:00:00'
      AND transaction_time <  '2027-01-01 00:00:00'
),
StatementWithPreviousBalance AS (
    SELECT
        transaction_id,
        account_id,
        transaction_time,
        transaction_type,
        amount,
        balance_after,
        description,
        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_time, transaction_id
        ) AS row_num,
        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_time, transaction_id
        ) AS previous_balance
    FROM MonthlyStatement
)
SELECT *
FROM StatementWithPreviousBalance
ORDER BY account_id, transaction_time, transaction_id;


-- =========================================================
-- TASK 5 - AUTOCOMMIT DEMONSTRATION
-- With autocommit=1, each standalone UPDATE is committed
-- immediately. A later ROLLBACK cannot undo that update.
-- =========================================================

SELECT 'TASK 5 - AUTOCOMMIT CURRENT SETTING' AS section;
SELECT @@autocommit AS autocommit_setting;

SET autocommit = 1;

SELECT balance AS balance_before_autocommit_update
FROM Accounts WHERE account_id = 1004;

UPDATE Accounts
SET balance = balance + 100.00
WHERE account_id = 1004;

ROLLBACK; -- No effect: the UPDATE was already committed.

SELECT balance AS balance_after_autocommit_update
FROM Accounts WHERE account_id = 1004;


-- =========================================================
-- TASK 5 - TWO-SESSION ISOLATION-LEVEL EXPERIMENT
-- Run these manually in TWO separate Workbench query tabs.
-- The two sessions must connect to this same MySQL server.
-- =========================================================

-- READ COMMITTED EXPERIMENT
-- SESSION A:
-- SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- START TRANSACTION;
-- SELECT balance FROM Accounts WHERE account_id = 1004;
--
-- SESSION B:
-- START TRANSACTION;
-- UPDATE Accounts SET balance = balance + 500
-- WHERE account_id = 1004;
-- COMMIT;
--
-- SESSION A:
-- SELECT balance FROM Accounts WHERE account_id = 1004;
-- COMMIT;
-- Expected: Session A's second SELECT can see Session B's
-- newly committed value because READ COMMITTED takes a fresh
-- snapshot for each consistent read.

-- REPEATABLE READ EXPERIMENT
-- First ensure both sessions are outside any transaction.
-- SESSION A:
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT balance FROM Accounts WHERE account_id = 1004;
--
-- SESSION B:
-- START TRANSACTION;
-- UPDATE Accounts SET balance = balance + 500
-- WHERE account_id = 1004;
-- COMMIT;
--
-- SESSION A:
-- SELECT balance FROM Accounts WHERE account_id = 1004;
-- COMMIT;
-- Expected: Session A's second consistent SELECT shows the
-- original transaction snapshot. A new transaction can see
-- Session B's committed update.

-- Restore the default autocommit setting for this session.
SET autocommit = 1;

-- END OF SET 1 - BANK FUNDS TRANSFER
