-- TASK 3 – DATABASE AND TABLE OPERATIONS
-- Run this in a practice environment only. DROP DATABASE deletes all its data.

-- 1. Create a user-defined database.
CREATE DATABASE IF NOT EXISTS hospital_practice_demo;

-- 2. Select the database and create a sample table.
USE hospital_practice_demo;
CREATE TABLE IF NOT EXISTS Patient_Temp (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL
);

INSERT INTO Patient_Temp (patient_name) VALUES ('Sample Patient');

-- 3. Rename a table.
RENAME TABLE Patient_Temp TO Patient_Archive;

-- 4. Drop and recreate the practice database.
-- The DROP command removes the database, its tables and stored data.
DROP DATABASE hospital_practice_demo;

CREATE DATABASE hospital_practice_demo;
USE hospital_practice_demo;

CREATE TABLE Operation_Check (
    id INT AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(100)
);
INSERT INTO Operation_Check (note) VALUES ('Database recreated successfully');

-- What happens to files?
-- MySQL manages database storage files internally. DROP DATABASE removes the
-- database's tables and associated storage objects from the MySQL data directory
-- (subject to the storage engine and server configuration). Do not manually
-- delete files from the data directory while MySQL is running.
-- CREATE DATABASE creates a new empty database; it does not restore old data.
-- RENAME TABLE changes the table name/metadata; it does not delete table rows.
