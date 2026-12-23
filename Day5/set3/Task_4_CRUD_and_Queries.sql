-- TASK 4 – INSERT, UPDATE, DELETE AND RETRIEVAL
USE hospital_records;

-- INSERT a new patient.
INSERT INTO Patient (patient_name, patient_address, patient_phone)
VALUES ('Nisha V', '3 Temple Street, Madurai', '9000000006');

-- INSERT a visit for the new patient with doctor_id 1.
INSERT INTO Visit
(patient_id, doctor_id, visit_date, diagnosis, prescription)
VALUES (LAST_INSERT_ID(), 1, CURRENT_DATE, 'Routine consultation', 'Follow-up if required');

-- UPDATE a patient's address.
UPDATE Patient
SET patient_address = '25 New Street, Madurai'
WHERE patient_id = 2;

-- UPDATE visit status.
UPDATE Visit
SET visit_status = 'CLOSED'
WHERE visit_id = 2;

-- DELETE a billing row first, then its visit if deletion is required.
-- This example deletes the sample billing and visit with visit_id 6.
DELETE FROM Billing WHERE visit_id = 6;
DELETE FROM Visit WHERE visit_id = 6;

-- Retrieve patients who visited during a given month (example: December 2026).
SELECT p.patient_id, p.patient_name, v.visit_date, v.diagnosis
FROM Patient p
JOIN Visit v ON p.patient_id = v.patient_id
WHERE v.visit_date >= '2026-12-01'
  AND v.visit_date <  '2027-01-01'
ORDER BY v.visit_date;

-- Retrieve doctors belonging to a selected department (example: Cardiology).
SELECT d.doctor_id, d.doctor_name, dep.department_name
FROM Doctor d
JOIN Department dep ON d.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology';

-- Optional: show all visits with doctor and department details.
SELECT v.visit_id, p.patient_name, d.doctor_name, dep.department_name,
       v.visit_date, v.diagnosis, v.visit_status
FROM Visit v
JOIN Patient p ON v.patient_id = p.patient_id
JOIN Doctor d ON v.doctor_id = d.doctor_id
JOIN Department dep ON d.department_id = dep.department_id;
