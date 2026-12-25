

DROP DATABASE IF EXISTS LogisticsDB;
CREATE DATABASE LogisticsDB;
USE LogisticsDB;

-- 1. TABLE CREATION
CREATE TABLE Hubs (
  hub_id INT PRIMARY KEY,
  hub_name VARCHAR(60) NOT NULL
);
CREATE TABLE Carriers (
  carrier_id INT PRIMARY KEY,
  carrier_name VARCHAR(60) NOT NULL
);
CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(80) NOT NULL
);
CREATE TABLE Employees (
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(80) NOT NULL,
  supervisor_id INT NULL,
  FOREIGN KEY (supervisor_id) REFERENCES Employees(employee_id)
);
CREATE TABLE Shipments (
  shipment_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  carrier_id INT NOT NULL,
  origin_hub_id INT NOT NULL,
  destination_hub_id INT NOT NULL,
  ship_date DATE NOT NULL,
  expected_delivery_date DATE NOT NULL,
  actual_delivery_date DATE NULL,
  shipping_cost DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
  FOREIGN KEY (carrier_id) REFERENCES Carriers(carrier_id),
  FOREIGN KEY (origin_hub_id) REFERENCES Hubs(hub_id),
  FOREIGN KEY (destination_hub_id) REFERENCES Hubs(hub_id)
);
CREATE TABLE Delivery_Events (
  event_id INT PRIMARY KEY,
  shipment_id INT NOT NULL,
  hub_id INT NOT NULL,
  event_type VARCHAR(50) NOT NULL,
  event_date DATE NOT NULL,
  FOREIGN KEY (shipment_id) REFERENCES Shipments(shipment_id),
  FOREIGN KEY (hub_id) REFERENCES Hubs(hub_id)
);

-- 2. SAMPLE VALUES
INSERT INTO Hubs VALUES
(1,'Chennai Central'),(2,'Coimbatore Hub'),(3,'Madurai Central'),
(4,'Trichy Hub'),(5,'Salem North');

INSERT INTO Carriers VALUES
(1,'BlueDart'),(2,'FastLine'),(3,'QuickShip'),(4,'National Cargo');

INSERT INTO Customers VALUES
(1,'Anu Rao'),(2,'Ravi Kumar'),(3,'Nisha Verma'),(4,'Arun Kumar');

-- Insert managers first, then their reporting employees.
INSERT INTO Employees VALUES
(101,'Meena Raj',NULL),(104,'Ravi Kumar',NULL);
INSERT INTO Employees VALUES
(102,'Arun Kumar',101),(103,'Priya S',101),(105,'Divya M',104);

INSERT INTO Shipments VALUES
(1001,1,1,1,2,'2026-12-01','2026-12-05','2026-12-09',850.00),
(1002,2,2,2,3,'2026-12-03','2026-12-07','2026-12-08',620.00),
(1003,3,3,3,4,'2026-12-04','2026-12-08','2026-12-11',540.00),
(1004,1,2,1,3,'2026-12-06','2026-12-10','2026-12-11',900.00),
(1005,2,1,2,4,'2026-12-08','2026-12-12',NULL,700.00),
(1006,4,3,3,2,'2026-12-09','2026-12-13','2026-12-13',750.00),
(1007,3,1,4,1,'2026-12-10','2026-12-14','2026-12-18',1100.00),
(1008,1,3,1,4,'2026-12-11','2026-12-15','2026-12-16',650.00),
(1009,4,2,2,1,'2026-12-12','2026-12-16','2026-12-17',980.00);

INSERT INTO Delivery_Events VALUES
(501,1001,1,'Picked Up','2026-12-01'),
(502,1001,2,'Arrived at Hub','2026-12-03'),
(503,1002,2,'Picked Up','2026-12-03'),
(504,1002,3,'Delivered','2026-12-08'),
(505,1003,3,'Picked Up','2026-12-04'),
(506,1003,4,'Delivered','2026-12-11'),
(507,1004,1,'Picked Up','2026-12-06'),
(508,1006,3,'Picked Up','2026-12-09'),
(509,1007,4,'In Transit','2026-12-15');

-- TASK 1: TEN JOIN BUSINESS QUESTIONS

-- Q1. Shipments delayed by more than two days with carrier names
SELECT s.shipment_id,c.carrier_name,s.expected_delivery_date,s.actual_delivery_date,
       DATEDIFF(s.actual_delivery_date,s.expected_delivery_date) AS delay_days
FROM Shipments s INNER JOIN Carriers c ON s.carrier_id=c.carrier_id
WHERE s.actual_delivery_date IS NOT NULL
  AND DATEDIFF(s.actual_delivery_date,s.expected_delivery_date)>2;

-- Q2. Hubs with no outbound shipments
SELECT h.hub_id,h.hub_name
FROM Hubs h LEFT JOIN Shipments s ON h.hub_id=s.origin_hub_id
WHERE s.shipment_id IS NULL;

-- Q3. Employees with their supervisors (SELF JOIN)
SELECT e.employee_id,e.employee_name,sup.employee_name AS supervisor_name
FROM Employees e LEFT JOIN Employees sup ON e.supervisor_id=sup.employee_id;

-- Q4. All shipments and their delivery events, including no-event shipments
SELECT s.shipment_id,s.ship_date,de.event_type,de.event_date
FROM Shipments s LEFT JOIN Delivery_Events de ON s.shipment_id=de.shipment_id
ORDER BY s.shipment_id,de.event_date;

-- Q5. Shipment with customer, carrier, origin and destination hub
SELECT s.shipment_id,cu.customer_name,ca.carrier_name,
       h1.hub_name AS origin_hub,h2.hub_name AS destination_hub,s.shipping_cost
FROM Shipments s
INNER JOIN Customers cu ON s.customer_id=cu.customer_id
INNER JOIN Carriers ca ON s.carrier_id=ca.carrier_id
INNER JOIN Hubs h1 ON s.origin_hub_id=h1.hub_id
INNER JOIN Hubs h2 ON s.destination_hub_id=h2.hub_id;

-- Q6. All customers and their shipments (RIGHT JOIN)
SELECT cu.customer_id,cu.customer_name,s.shipment_id,s.ship_date,s.shipping_cost
FROM Shipments s RIGHT JOIN Customers cu ON s.customer_id=cu.customer_id;

-- Q7. Carriers that have not handled shipments
SELECT c.carrier_id,c.carrier_name
FROM Carriers c LEFT JOIN Shipments s ON c.carrier_id=s.carrier_id
WHERE s.shipment_id IS NULL;

-- Q8. Delivery events with shipment and hub information
SELECT de.event_id,de.event_type,de.event_date,s.shipment_id,h.hub_name
FROM Delivery_Events de
INNER JOIN Shipments s ON de.shipment_id=s.shipment_id
INNER JOIN Hubs h ON de.hub_id=h.hub_id;

-- Q9. Outbound shipment count for every hub, including zero
SELECT h.hub_id,h.hub_name,COUNT(s.shipment_id) AS outbound_shipment_count
FROM Hubs h LEFT JOIN Shipments s ON h.hub_id=s.origin_hub_id
GROUP BY h.hub_id,h.hub_name;

-- Q10. Shipment tracking report
SELECT s.shipment_id,cu.customer_name,ca.carrier_name,s.ship_date,
       s.expected_delivery_date,de.event_type,de.event_date
FROM Shipments s
INNER JOIN Customers cu ON s.customer_id=cu.customer_id
INNER JOIN Carriers ca ON s.carrier_id=ca.carrier_id
LEFT JOIN Delivery_Events de ON s.shipment_id=de.shipment_id
ORDER BY s.shipment_id,de.event_date DESC;

-- TASK 2: IN, EXISTS, ANY AND ALL

-- Q11. Customers who have shipped to EVERY hub (double NOT EXISTS)
SELECT cu.customer_id,cu.customer_name
FROM Customers cu
WHERE NOT EXISTS (
  SELECT 1 FROM Hubs h
  WHERE NOT EXISTS (
    SELECT 1 FROM Shipments s
    WHERE s.customer_id=cu.customer_id
      AND s.destination_hub_id=h.hub_id
  )
);

-- Q12. Customers who shipped to selected hubs (IN)
SELECT customer_id,customer_name
FROM Customers
WHERE customer_id IN (
  SELECT customer_id FROM Shipments
  WHERE destination_hub_id IN (2,3,4)
);

-- Q13. Customers with at least one shipment (EXISTS)
SELECT cu.customer_id,cu.customer_name
FROM Customers cu
WHERE EXISTS (
  SELECT 1 FROM Shipments s WHERE s.customer_id=cu.customer_id
);

-- Q14. Carriers whose average delay is above overall average
SELECT c.carrier_id,c.carrier_name,
       AVG(DATEDIFF(s.actual_delivery_date,s.expected_delivery_date)) AS avg_delay
FROM Carriers c INNER JOIN Shipments s ON c.carrier_id=s.carrier_id
WHERE s.actual_delivery_date IS NOT NULL
GROUP BY c.carrier_id,c.carrier_name
HAVING avg_delay > (
  SELECT AVG(DATEDIFF(actual_delivery_date,expected_delivery_date))
  FROM Shipments WHERE actual_delivery_date IS NOT NULL
);

-- Q15. Shipment costs greater than ANY cost to hub 3
SELECT shipment_id,destination_hub_id,shipping_cost
FROM Shipments
WHERE shipping_cost > ANY (
  SELECT shipping_cost FROM Shipments WHERE destination_hub_id=3
);

-- Q16. Shipment costs greater than ALL costs to hub 3
SELECT shipment_id,destination_hub_id,shipping_cost
FROM Shipments
WHERE shipping_cost > ALL (
  SELECT shipping_cost FROM Shipments WHERE destination_hub_id=3
);

-- TASK 3: REWRITE TWO SUBQUERIES AS JOINS

-- Example 1A. Subquery: customers with shipments
SELECT customer_id,customer_name
FROM Customers
WHERE customer_id IN (SELECT customer_id FROM Shipments);

-- Example 1B. Equivalent JOIN
SELECT DISTINCT cu.customer_id,cu.customer_name
FROM Customers cu INNER JOIN Shipments s ON cu.customer_id=s.customer_id;

-- Example 2A. Subquery: shipments handled by FastLine
SELECT shipment_id,shipping_cost
FROM Shipments
WHERE carrier_id IN (
  SELECT carrier_id FROM Carriers WHERE carrier_name='FastLine'
);

-- Example 2B. Equivalent JOIN
SELECT s.shipment_id,s.shipping_cost,c.carrier_name
FROM Shipments s INNER JOIN Carriers c ON s.carrier_id=c.carrier_id
WHERE c.carrier_name='FastLine';


-- TASK 4: SECOND-HIGHEST DISTINCT SHIPPING COST PER DESTINATION HUB
SELECT h.hub_id,h.hub_name,
       (SELECT MAX(s2.shipping_cost)
        FROM Shipments s2
        WHERE s2.destination_hub_id=h.hub_id
          AND s2.shipping_cost < (
            SELECT MAX(s3.shipping_cost)
            FROM Shipments s3
            WHERE s3.destination_hub_id=h.hub_id
          )
       ) AS second_highest_shipping_cost
FROM Hubs h
WHERE EXISTS (
  SELECT 1 FROM Shipments s WHERE s.destination_hub_id=h.hub_id
)
HAVING second_highest_shipping_cost IS NOT NULL
ORDER BY h.hub_id;
