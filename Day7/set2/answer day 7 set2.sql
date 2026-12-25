

DROP DATABASE IF EXISTS BankCreditDB;
CREATE DATABASE BankCreditDB;
USE BankCreditDB;

-- 1. TABLE CREATION

CREATE TABLE Branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    city VARCHAR(60)
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    loan_type VARCHAR(50) NOT NULL,
    loan_amount DECIMAL(12,2) NOT NULL,
    loan_date DATE NOT NULL,
    total_installments INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

-- One row represents one scheduled instalment.
-- paid_date is NULL when the instalment has not been paid.
CREATE TABLE Loan_Installments (
    installment_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    installment_no INT NOT NULL,
    due_date DATE NOT NULL,
    paid_date DATE NULL,
    installment_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

-- A customer may guarantee another customer's loan.
-- The same customer may also have a loan of their own.
CREATE TABLE Guarantors (
    guarantor_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    guarantor_customer_id INT NOT NULL,
    guarantee_date DATE NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id),
    FOREIGN KEY (guarantor_customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    repayment_date DATE NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

-- 2. SAMPLE DATA

INSERT INTO Branches VALUES
(1, 'Madurai Main Branch', 'Madurai'),
(2, 'Chennai Central Branch', 'Chennai'),
(3, 'Coimbatore Branch', 'Coimbatore'),
(4, 'Trichy Branch', 'Tiruchirappalli'),
(5, 'Salem Branch', 'Salem');

INSERT INTO Customers VALUES
(101, 'Arun Kumar', '9000000101', 'Madurai'),
(102, 'Priya Devi', '9000000102', 'Chennai'),
(103, 'Rahul Raj', '9000000103', 'Coimbatore'),
(104, 'Meena S', '9000000104', 'Madurai'),
(105, 'Karthik M', '9000000105', 'Trichy'),
(106, 'Divya R', '9000000106', 'Chennai'),
(107, 'Vijay Anand', '9000000107', 'Salem'),
(108, 'Nila P', '9000000108', 'Coimbatore'),
(109, 'Sanjay Kumar', '9000000109', 'Madurai');

INSERT INTO Loans VALUES
(1001, 101, 1, 'Home',       2500000.00, '2025-01-10', 12),
(1002, 102, 2, 'Car',         800000.00, '2025-02-15', 12),
(1003, 103, 3, 'Personal',    300000.00, '2025-03-01', 12),
(1004, 104, 1, 'Education',   500000.00, '2025-04-12', 12),
(1005, 101, 2, 'Business',   1200000.00, '2025-05-20', 12),
(1006, 105, 4, 'Home',       1800000.00, '2025-06-05', 12),
(1007, 106, 2, 'Personal',    250000.00, '2025-07-18', 12),
(1008, 108, 3, 'Business',   1500000.00, '2025-08-22', 12),
(1009, 107, 4, 'Car',         650000.00, '2025-09-11', 12),
(1010, 103, 1, 'Business',    900000.00, '2025-10-03', 12);

-- Instalments for loan 1001: four unpaid instalments already overdue
-- relative to the fixed sample reporting date 2026-12-25.
-- Other loans provide a mix of paid and unpaid instalments.
INSERT INTO Loan_Installments VALUES
(1, 1001, 1, '2026-01-10', NULL, 220000.00),
(2, 1001, 2, '2026-02-10', NULL, 220000.00),
(3, 1001, 3, '2026-03-10', NULL, 220000.00),
(4, 1001, 4, '2026-04-10', NULL, 220000.00),
(5, 1001, 5, '2026-05-10', '2026-05-09', 220000.00),
(6, 1002, 1, '2026-10-15', '2026-10-14', 70000.00),
(7, 1002, 2, '2026-11-15', '2026-11-14', 70000.00),
(8, 1002, 3, '2026-12-15', NULL, 70000.00),
(9, 1003, 1, '2026-09-01', NULL, 30000.00),
(10, 1003, 2, '2026-10-01', NULL, 30000.00),
(11, 1003, 3, '2026-11-01', '2026-11-05', 30000.00),
(12, 1004, 1, '2026-10-12', '2026-10-10', 45000.00),
(13, 1004, 2, '2026-11-12', '2026-11-11', 45000.00),
(14, 1005, 1, '2026-08-20', NULL, 110000.00),
(15, 1005, 2, '2026-09-20', NULL, 110000.00),
(16, 1005, 3, '2026-10-20', NULL, 110000.00),
(17, 1005, 4, '2026-11-20', NULL, 110000.00),
(18, 1006, 1, '2026-10-05', '2026-10-04', 160000.00),
(19, 1006, 2, '2026-11-05', '2026-11-04', 160000.00),
(20, 1007, 1, '2026-11-18', NULL, 25000.00),
(21, 1008, 1, '2026-09-22', '2026-09-21', 130000.00),
(22, 1008, 2, '2026-10-22', '2026-10-21', 130000.00),
(23, 1009, 1, '2026-11-11', NULL, 60000.00),
(24, 1010, 1, '2026-08-03', NULL, 80000.00),
(25, 1010, 2, '2026-09-03', NULL, 80000.00),
(26, 1010, 3, '2026-10-03', NULL, 80000.00),
(27, 1010, 4, '2026-11-03', NULL, 80000.00);

INSERT INTO Guarantors VALUES
(1, 1001, 102, '2025-01-08'),
(2, 1002, 101, '2025-02-12'),
(3, 1003, 104, '2025-02-27'),
(4, 1006, 103, '2025-06-01'),
(5, 1008, 101, '2025-08-18'),
(6, 1009, 106, '2025-09-08');

INSERT INTO Repayments VALUES
(1, 1002, '2026-10-14', 70000.00),
(2, 1002, '2026-11-14', 70000.00),
(3, 1003, '2026-11-05', 30000.00),
(4, 1004, '2026-10-10', 45000.00),
(5, 1004, '2026-11-11', 45000.00),
(6, 1006, '2026-10-04', 160000.00),
(7, 1006, '2026-11-04', 160000.00),
(8, 1008, '2026-09-21', 130000.00),
(9, 1008, '2026-10-21', 130000.00);

-- 3. TASK 1 - TEN JOIN QUESTIONS

-- Q1. Display loans overdue by more than three unpaid instalments.
SELECT l.loan_id, c.customer_name, b.branch_name,
       COUNT(li.installment_id) AS overdue_installments
FROM Loans l
JOIN Customers c ON l.customer_id = c.customer_id
JOIN Branches b ON l.branch_id = b.branch_id
JOIN Loan_Installments li ON l.loan_id = li.loan_id
WHERE li.due_date < '2026-12-25'
  AND li.paid_date IS NULL
GROUP BY l.loan_id, c.customer_name, b.branch_name
HAVING COUNT(li.installment_id) > 3;

-- Q2. Find customers who have loans in more than one branch.
SELECT c.customer_id, c.customer_name,
       COUNT(DISTINCT l.branch_id) AS branch_count
FROM Customers c
JOIN Loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

-- Q3. Find guarantors who are also borrowers (self-relationship through Customers).
SELECT DISTINCT g.guarantor_customer_id,
       gc.customer_name AS guarantor_name,
       own.loan_id AS own_loan_id,
       own.branch_id AS own_loan_branch
FROM Guarantors g
JOIN Customers gc ON g.guarantor_customer_id = gc.customer_id
JOIN Loans own ON own.customer_id = g.guarantor_customer_id;

-- Q4. List all branches, including branches that have no loans.
SELECT b.branch_id, b.branch_name, l.loan_id, l.loan_amount
FROM Branches b
LEFT JOIN Loans l ON b.branch_id = l.branch_id
ORDER BY b.branch_id, l.loan_id;

-- Q5. Show loan details with customer and branch names.
SELECT l.loan_id, c.customer_name, b.branch_name,
       l.loan_type, l.loan_amount, l.loan_date
FROM Loans l
INNER JOIN Customers c ON l.customer_id = c.customer_id
INNER JOIN Branches b ON l.branch_id = b.branch_id;

-- Q6. Show every customer and any loan they have, including customers with no loans.
SELECT c.customer_id, c.customer_name, l.loan_id, l.loan_amount
FROM Customers c
LEFT JOIN Loans l ON c.customer_id = l.customer_id
ORDER BY c.customer_id;

-- Q7. Show all loans and their guarantor names, including loans without a guarantor.
SELECT l.loan_id, c.customer_name AS borrower_name,
       gc.customer_name AS guarantor_name
FROM Loans l
JOIN Customers c ON l.customer_id = c.customer_id
LEFT JOIN Guarantors g ON l.loan_id = g.loan_id
LEFT JOIN Customers gc ON g.guarantor_customer_id = gc.customer_id;

-- Q8. Show repayment details with loan, borrower and branch information.
SELECT r.repayment_id, r.repayment_date, r.amount_paid,
       l.loan_id, c.customer_name, b.branch_name
FROM Repayments r
JOIN Loans l ON r.loan_id = l.loan_id
JOIN Customers c ON l.customer_id = c.customer_id
JOIN Branches b ON l.branch_id = b.branch_id;

-- Q9. Count the number of loans in each branch, including zero-loan branches.
SELECT b.branch_id, b.branch_name, COUNT(l.loan_id) AS total_loans
FROM Branches b
LEFT JOIN Loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY b.branch_id;

-- Q10. Show each loan instalment and its payment status.
SELECT l.loan_id, c.customer_name, li.installment_no,
       li.due_date, li.paid_date,
       CASE WHEN li.paid_date IS NULL THEN 'Unpaid' ELSE 'Paid' END AS payment_status
FROM Loans l
JOIN Customers c ON l.customer_id = c.customer_id
JOIN Loan_Installments li ON l.loan_id = li.loan_id
ORDER BY l.loan_id, li.installment_no;

-- 4. TASK 2 - CORRELATED AND UNCORRELATED SUBQUERIES
-- Definition used here: loan exposure = total original loan amount.
-- Compare each customer's total exposure in a branch with the average
-- customer exposure for that same branch.

-- Q11. CORRELATED subquery: customer exposure greater than branch average.
SELECT x.branch_id, x.customer_id, x.customer_name, x.total_exposure
FROM (
    SELECT l.branch_id, c.customer_id, c.customer_name,
           SUM(l.loan_amount) AS total_exposure
    FROM Loans l
    JOIN Customers c ON l.customer_id = c.customer_id
    GROUP BY l.branch_id, c.customer_id, c.customer_name
) x
WHERE x.total_exposure > (
    SELECT AVG(y.customer_exposure)
    FROM (
        SELECT l2.customer_id, SUM(l2.loan_amount) AS customer_exposure
        FROM Loans l2
        WHERE l2.branch_id = x.branch_id
        GROUP BY l2.customer_id
    ) y
);

-- Q12. UNCORRELATED subquery version using a derived table of branch averages.
SELECT x.branch_id, x.customer_id, x.customer_name, x.total_exposure
FROM (
    SELECT l.branch_id, c.customer_id, c.customer_name,
           SUM(l.loan_amount) AS total_exposure
    FROM Loans l
    JOIN Customers c ON l.customer_id = c.customer_id
    GROUP BY l.branch_id, c.customer_id, c.customer_name
) x
JOIN (
    SELECT branch_id, AVG(customer_exposure) AS avg_branch_exposure
    FROM (
        SELECT branch_id, customer_id,
               SUM(loan_amount) AS customer_exposure
        FROM Loans
        GROUP BY branch_id, customer_id
    ) customer_totals
    GROUP BY branch_id
) a ON x.branch_id = a.branch_id
WHERE x.total_exposure > a.avg_branch_exposure;

-- 5. TASK 3 - EXISTS AND NOT EXISTS
-- Q13. Customers with at least one loan and no repayment in the last 60 days.
-- Fixed reporting date: 2026-12-25. Change this date when practising later.
SELECT c.customer_id, c.customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM Loans l
    JOIN Repayments r ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.repayment_date >= DATE_SUB('2026-12-25', INTERVAL 60 DAY)
      AND r.repayment_date <= '2026-12-25'
);

-- 6. TASK 4 - NESTED SUBQUERY
-- Q14. Branches whose highest loan amount is greater than the average
-- of the maximum loan amount across all branches.
SELECT b.branch_id, b.branch_name,
       MAX(l.loan_amount) AS highest_loan
FROM Branches b
JOIN Loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) > (
    SELECT AVG(branch_maximum)
    FROM (
        SELECT MAX(loan_amount) AS branch_maximum
        FROM Loans
        GROUP BY branch_id
    ) AS branch_maximums
);



