-- Task 2: Sample data (10 rows in each main table)
USE bank_branch_accounts;

INSERT INTO branches (branch_name, branch_address) VALUES
('Central Branch','12 Main Road'), ('North Branch','45 North Street'),
('South Branch','18 South Avenue'), ('East Branch','77 East Road'),
('West Branch','20 West Street'), ('Market Branch','5 Market Lane'),
('Airport Branch','9 Airport Road'), ('Lake Branch','31 Lake View'),
('Hill Branch','62 Hill Road'), ('City Branch','100 City Centre');

INSERT INTO customers (customer_name, address, email) VALUES
('Arun Kumar','10 Park Street','arun@example.com'),
('Meena Ravi','21 Lake Road','meena@example.com'),
('Karthik S','8 Temple Street','karthik@example.com'),
('Divya M','19 Garden Road','divya@example.com'),
('Ravi Kumar','4 Station Road','ravi@example.com'),
('Nisha P','33 Market Street','nisha@example.com'),
('Sanjay R','17 River Road','sanjay@example.com'),
('Priya S','29 School Road','priya@example.com'),
('Vijay A','6 Hill Street','vijay@example.com'),
('Anitha B','50 North Road','anitha@example.com');

INSERT INTO relationship_managers (manager_name, branch_id) VALUES
('R. Kumar',1), ('S. Priya',2), ('M. Anand',3), ('K. Devi',4),
('A. Joseph',5), ('P. Nair',6), ('V. Shah',7), ('T. Roy',8),
('D. Singh',9), ('L. Das',10);

INSERT INTO accounts
(account_number, account_type, branch_id, manager_id, balance, opened_date) VALUES
('1000000001','SAVINGS',1,1,25000.00,'2026-10-05'),
('1000000002','CURRENT',2,2,85000.00,'2026-10-12'),
('1000000003','SALARY',3,3,18000.00,'2026-11-01'),
('1000000004','SAVINGS',4,4,42000.00,'2026-11-15'),
('1000000005','FIXED_DEPOSIT',5,5,150000.00,'2026-12-01'),
('1000000006','SAVINGS',6,6,12000.00,'2026-12-10'),
('1000000007','CURRENT',7,7,95000.00,'2026-09-20'),
('1000000008','SALARY',8,8,22000.00,'2026-08-18'),
('1000000009','SAVINGS',9,9,31000.00,'2026-07-25'),
('1000000010','CURRENT',10,10,67000.00,'2026-06-11');

INSERT INTO customer_accounts (customer_id, account_id, holder_role) VALUES
(1,1,'PRIMARY'), (2,2,'PRIMARY'), (3,3,'PRIMARY'),
(4,4,'PRIMARY'), (5,5,'PRIMARY'), (6,6,'PRIMARY'),
(7,7,'PRIMARY'), (8,8,'PRIMARY'), (9,9,'PRIMARY'),
(10,10,'PRIMARY');
