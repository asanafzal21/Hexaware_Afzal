-- Task 3: Compare DROP, TRUNCATE and DELETE
-- Run in the bank_branch_accounts database.
USE bank_branch_accounts;

-- Create independent test tables so each operation can be demonstrated.
DROP TABLE IF EXISTS test_delete;
DROP TABLE IF EXISTS test_truncate;
DROP TABLE IF EXISTS test_drop;

CREATE TABLE test_delete (
    id INT AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE test_truncate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE test_drop (
    id INT AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

-- DELETE test: insert, delete rows, then insert again.
INSERT INTO test_delete (note) VALUES ('first'), ('second');
SELECT * FROM test_delete;
DELETE FROM test_delete WHERE id >= 1;
SELECT * FROM test_delete;
INSERT INTO test_delete (note) VALUES ('after delete');
SELECT * FROM test_delete; -- next id normally continues (3), not reset.

-- Rollback demonstration for DELETE (InnoDB):
START TRANSACTION;
DELETE FROM test_delete WHERE id = 3;
SELECT * FROM test_delete; -- row is absent inside transaction
ROLLBACK;
SELECT * FROM test_delete; -- row is restored after rollback.

-- TRUNCATE test: removes all rows and resets AUTO_INCREMENT.
INSERT INTO test_truncate (note) VALUES ('first'), ('second');
SELECT * FROM test_truncate;
TRUNCATE TABLE test_truncate;
SELECT * FROM test_truncate; -- empty
INSERT INTO test_truncate (note) VALUES ('after truncate');
SELECT * FROM test_truncate; -- id starts again at 1.
-- TRUNCATE is DDL and causes an implicit commit; it cannot be rolled back.

-- DROP test: removes the entire table definition and its data.
INSERT INTO test_drop (note) VALUES ('first'), ('second');
SELECT * FROM test_drop;
DROP TABLE test_drop;
-- The table no longer exists. DROP is DDL, implicitly commits and cannot be rolled back.

-- Summary:
-- DELETE: removes selected rows; WHERE is allowed; InnoDB DELETE can be rolled back
--         inside an active transaction; AUTO_INCREMENT is not reset.
-- TRUNCATE: removes all rows; no WHERE; resets AUTO_INCREMENT; cannot be rolled back.
-- DROP: removes the table structure and all its data; cannot be rolled back.
