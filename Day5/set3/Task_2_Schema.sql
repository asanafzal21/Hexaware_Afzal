-- TASK 2 – HOSPITAL PATIENT RECORDS SCHEMA
CREATE DATABASE IF NOT EXISTS hospital_records;
USE hospital_records;

CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(120) NOT NULL,
    patient_address VARCHAR(255) NOT NULL,
    patient_phone VARCHAR(20) UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(120) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_doctor_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Visit (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    prescription TEXT,
    visit_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_visit_date CHECK (visit_date >= '1900-01-01'
                                     AND visit_date <= CURRENT_DATE),
    CONSTRAINT chk_visit_status CHECK (visit_status IN ('OPEN','IN_PROGRESS','CLOSED')),
    CONSTRAINT fk_visit_patient
        FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_visit_doctor
        FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Billing (
    billing_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    CONSTRAINT chk_bill_amount CHECK (bill_amount >= 0),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('PENDING','PAID','PARTIAL')),
    CONSTRAINT fk_billing_visit
        FOREIGN KEY (visit_id) REFERENCES Visit(visit_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
