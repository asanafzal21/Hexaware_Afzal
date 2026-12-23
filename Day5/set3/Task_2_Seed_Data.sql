-- TASK 2 – SAMPLE DATA
USE hospital_records;

INSERT INTO Department (department_name) VALUES
('Cardiology'), ('Neurology'), ('Orthopedics'), ('General Medicine');

INSERT INTO Patient (patient_name, patient_address, patient_phone) VALUES
('Arun Kumar', '12 Lake Road, Madurai', '9000000001'),
('Priya S', '8 Market Street, Madurai', '9000000002'),
('Rahul M', '21 Anna Nagar, Chennai', '9000000003'),
('Divya R', '5 North Street, Tirunelveli', '9000000004'),
('Kavin P', '17 Gandhi Road, Coimbatore', '9000000005');

INSERT INTO Doctor (doctor_name, department_id) VALUES
('Dr. Meena', 1), ('Dr. Joseph', 2), ('Dr. Kumar', 3),
('Dr. Anitha', 4), ('Dr. Farooq', 1);

INSERT INTO Visit
(patient_id, doctor_id, visit_date, diagnosis, prescription, visit_status) VALUES
(1, 1, '2026-12-02', 'High blood pressure', 'Regular monitoring and prescribed medicine', 'CLOSED'),
(2, 2, '2026-12-05', 'Migraine', 'Rest and prescribed tablets', 'OPEN'),
(3, 3, '2026-11-18', 'Knee pain', 'Physiotherapy', 'IN_PROGRESS'),
(4, 4, '2026-12-10', 'Fever', 'Fluids and prescribed medicine', 'CLOSED'),
(5, 5, '2026-10-22', 'Chest discomfort', 'Further cardiac evaluation', 'OPEN'),
(1, 4, '2026-12-19', 'General check-up', 'Routine follow-up', 'OPEN');

INSERT INTO Billing (visit_id, bill_amount, payment_status) VALUES
(1, 1500.00, 'PAID'),
(2, 900.00, 'PENDING'),
(3, 1200.00, 'PARTIAL'),
(4, 600.00, 'PAID'),
(5, 2000.00, 'PENDING'),
(6, 500.00, 'PENDING');
