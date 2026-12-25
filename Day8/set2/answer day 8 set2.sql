

DROP DATABASE IF EXISTS AirlineBookingDB;
CREATE DATABASE AirlineBookingDB;
USE AirlineBookingDB;

-- =========================================================
-- DATABASE SETUP AND SAMPLE VALUES
-- =========================================================

CREATE TABLE Flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(20) NOT NULL,
    origin VARCHAR(60) NOT NULL,
    destination VARCHAR(60) NOT NULL,
    flight_date DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    seat_status ENUM('AVAILABLE','BOOKED') NOT NULL DEFAULT 'AVAILABLE',
    CONSTRAINT fk_seat_flight
        FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    CONSTRAINT uq_flight_seat UNIQUE (flight_id, seat_number)
) ENGINE=InnoDB;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT NOT NULL,
    seat_id INT NOT NULL,
    passenger_id INT NOT NULL,
    booking_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fare DECIMAL(10,2) NOT NULL,
    booking_status ENUM('CONFIRMED','CANCELLED') NOT NULL DEFAULT 'CONFIRMED',
    CONSTRAINT fk_booking_flight
        FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    CONSTRAINT fk_booking_seat
        FOREIGN KEY (seat_id) REFERENCES Seats(seat_id),
    CONSTRAINT fk_booking_passenger
        FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    CONSTRAINT uq_booking_seat UNIQUE (seat_id)
) ENGINE=InnoDB;

INSERT INTO Flights VALUES
(1, 'AI101', 'Chennai', 'Delhi', '2027-01-10'),
(2, '6E205', 'Madurai', 'Bengaluru', '2027-01-11'),
(3, 'AI310', 'Mumbai', 'Kochi', '2027-01-12');

INSERT INTO Passengers VALUES
(101, 'Arun Kumar', 'arun@example.com'),
(102, 'Priya Sharma', 'priya@example.com'),
(103, 'Rahul Das', 'rahul@example.com'),
(104, 'Meena Ravi', 'meena@example.com'),
(105, 'Karthik Raj', 'karthik@example.com'),
(106, 'Divya Nair', 'divya@example.com'),
(107, 'Sanjay Kumar', 'sanjay@example.com'),
(108, 'Nila Thomas', 'nila@example.com');

INSERT INTO Seats (flight_id, seat_number, seat_status) VALUES
(1, '1A', 'AVAILABLE'),
(1, '1B', 'AVAILABLE'),
(1, '1C', 'AVAILABLE'),
(1, '2A', 'AVAILABLE'),
(1, '2B', 'AVAILABLE'),
(2, '1A', 'AVAILABLE'),
(2, '1B', 'AVAILABLE'),
(2, '1C', 'AVAILABLE'),
(3, '1A', 'AVAILABLE'),
(3, '1B', 'AVAILABLE');

-- Sample confirmed bookings for reports.
-- Leave Flight 1 seat 1A available to demonstrate Task 1 and Task 2.
INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 1, seat_id, 102, 15000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 1 AND seat_number = '1B';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 1, seat_id, 103, 18000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 1 AND seat_number = '1C';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 1, seat_id, 104, 18000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 1 AND seat_number = '2A';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 1, seat_id, 105, 22000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 1 AND seat_number = '2B';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 2, seat_id, 101, 7000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 2 AND seat_number = '1A';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 2, seat_id, 106, 9000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 2 AND seat_number = '1B';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 2, seat_id, 107, 9000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 2 AND seat_number = '1C';

INSERT INTO Bookings
    (flight_id, seat_id, passenger_id, fare, booking_status)
SELECT 3, seat_id, 108, 12000.00, 'CONFIRMED'
FROM Seats WHERE flight_id = 3 AND seat_number = '1A';

-- Synchronise seat status with the sample bookings.
UPDATE Seats s
JOIN Bookings b ON b.seat_id = s.seat_id
SET s.seat_status = 'BOOKED'
WHERE b.booking_status = 'CONFIRMED';

SELECT 'INITIAL FLIGHTS' AS section;
SELECT * FROM Flights;

SELECT 'INITIAL SEAT STATUS' AS section;
SELECT * FROM Seats ORDER BY flight_id, seat_number;

SELECT 'INITIAL BOOKINGS' AS section;
SELECT * FROM Bookings ORDER BY flight_id, booking_id;


-- =========================================================
-- TASK 1 - ATOMIC SEAT BOOKING TRANSACTION
-- Check seat using SELECT ... FOR UPDATE, validate availability,
-- insert booking and update seat status in one transaction.
-- =========================================================

DROP PROCEDURE IF EXISTS book_seat;
DELIMITER //

CREATE PROCEDURE book_seat(
    IN p_flight_id INT,
    IN p_seat_number VARCHAR(10),
    IN p_passenger_id INT,
    IN p_fare DECIMAL(10,2)
)
BEGIN
    DECLARE v_seat_id INT DEFAULT NULL;
    DECLARE v_seat_status VARCHAR(20);
    DECLARE v_flight_count INT DEFAULT 0;
    DECLARE v_passenger_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_fare IS NULL OR p_fare <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Fare must be greater than zero';
    END IF;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_flight_count
    FROM Flights
    WHERE flight_id = p_flight_id;

    SELECT COUNT(*) INTO v_passenger_count
    FROM Passengers
    WHERE passenger_id = p_passenger_id;

    IF v_flight_count = 0 OR v_passenger_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Flight or passenger does not exist';
    END IF;

    -- Lock the selected seat row. A second session requesting
    -- the same seat must wait until this transaction finishes.
    SELECT seat_id, seat_status
      INTO v_seat_id, v_seat_status
    FROM Seats
    WHERE flight_id = p_flight_id
      AND seat_number = p_seat_number
    FOR UPDATE;

    IF v_seat_status <> 'AVAILABLE' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Seat is already booked';
    END IF;

    INSERT INTO Bookings
        (flight_id, seat_id, passenger_id, fare, booking_status)
    VALUES
        (p_flight_id, v_seat_id, p_passenger_id, p_fare, 'CONFIRMED');

    UPDATE Seats
    SET seat_status = 'BOOKED'
    WHERE seat_id = v_seat_id;

    COMMIT;

    SELECT 'Booking successful' AS result,
           p_flight_id AS flight_id,
           p_seat_number AS seat_number,
           p_passenger_id AS passenger_id;
END //

DELIMITER ;

-- Book available seat 1A on Flight 1 for passenger 101.
CALL book_seat(1, '1A', 101, 20000.00);

SELECT 'TASK 1 - SEAT AFTER BOOKING' AS section;
SELECT f.flight_number, s.seat_number, s.seat_status,
       b.booking_id, p.passenger_name, b.fare, b.booking_status
FROM Seats s
JOIN Flights f ON f.flight_id = s.flight_id
LEFT JOIN Bookings b ON b.seat_id = s.seat_id
LEFT JOIN Passengers p ON p.passenger_id = b.passenger_id
WHERE s.flight_id = 1 AND s.seat_number = '1A';


-- =========================================================
-- TASK 2 - TWO-SESSION SIMULTANEOUS BOOKING EXPERIMENT
-- Reset Flight 2 seat 1A to AVAILABLE before performing this
-- experiment. Run Session A and Session B in separate tabs.
-- Do not run the two sessions simultaneously as one script.
-- =========================================================

-- Preparation (run once before opening the two-session test):
-- DELETE FROM Bookings
-- WHERE flight_id = 2
--   AND seat_id = (SELECT seat_id FROM
--       (SELECT seat_id FROM Seats
--        WHERE flight_id = 2 AND seat_number = '1A') AS x);
-- UPDATE Seats
-- SET seat_status = 'AVAILABLE'
-- WHERE flight_id = 2 AND seat_number = '1A';

-- SESSION A - execute these statements first:
-- START TRANSACTION;
-- SELECT seat_id, seat_status
-- FROM Seats
-- WHERE flight_id = 2 AND seat_number = '1A'
-- FOR UPDATE;
-- Keep this transaction open. Do not COMMIT yet.

-- SESSION B - while Session A is still open:
-- START TRANSACTION;
-- SELECT seat_id, seat_status
-- FROM Seats
-- WHERE flight_id = 2 AND seat_number = '1A'
-- FOR UPDATE;
-- Session B waits because Session A holds the row lock.

-- SESSION A - continue:
-- INSERT INTO Bookings (flight_id, seat_id, passenger_id, fare, booking_status)
-- SELECT 2, seat_id, 101, 8500.00, 'CONFIRMED'
-- FROM Seats
-- WHERE flight_id = 2 AND seat_number = '1A';
-- UPDATE Seats
-- SET seat_status = 'BOOKED'
-- WHERE flight_id = 2 AND seat_number = '1A';
-- COMMIT;

-- SESSION B - after Session A commits, its SELECT FOR UPDATE
-- resumes and sees seat_status = 'BOOKED'. It must not insert.
-- Run this check in Session B:
-- SELECT seat_id, seat_status
-- FROM Seats
-- WHERE flight_id = 2 AND seat_number = '1A';
-- ROLLBACK;
--
-- Expected locking behaviour:
-- 1. Session A obtains an exclusive row lock on the seat.
-- 2. Session B's SELECT ... FOR UPDATE waits for that lock.
-- 3. After Session A commits, Session B continues and reads
--    the updated BOOKED status.
-- 4. Session B rejects the booking. Only one booking is created.
-- 5. The UNIQUE constraint on Bookings.seat_id is an additional
--    safeguard against duplicate bookings for the same seat.

SELECT 'TASK 2 - CURRENT BOOKINGS FOR FLIGHT 2' AS section;
SELECT f.flight_number, s.seat_number, s.seat_status,
       b.booking_id, p.passenger_name, b.fare
FROM Seats s
JOIN Flights f ON f.flight_id = s.flight_id
LEFT JOIN Bookings b ON b.seat_id = s.seat_id
LEFT JOIN Passengers p ON p.passenger_id = b.passenger_id
WHERE s.flight_id = 2
ORDER BY s.seat_number;


-- =========================================================
-- TASK 3 - RANK PASSENGERS BY FARE PER FLIGHT
-- RANK leaves gaps after ties; DENSE_RANK does not.
-- =========================================================

SELECT
    f.flight_number,
    p.passenger_name,
    b.fare,
    RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,
    DENSE_RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank
FROM Bookings b
JOIN Flights f ON f.flight_id = b.flight_id
JOIN Passengers p ON p.passenger_id = b.passenger_id
WHERE b.booking_status = 'CONFIRMED'
ORDER BY f.flight_number, b.fare DESC, p.passenger_name;

-- Explanation:
-- Example fares: 22000, 18000, 18000, 15000
-- RANK:       1, 2, 2, 4
-- DENSE_RANK: 1, 2, 2, 3


-- =========================================================
-- TASK 4 - CTE REPORT WITH RUNNING REVENUE PER FLIGHT
-- The CTE first selects confirmed bookings. The outer query
-- calculates rank and cumulative revenue for each flight.
-- =========================================================

WITH FlightBookingReport AS (
    SELECT
        b.booking_id,
        b.flight_id,
        f.flight_number,
        p.passenger_id,
        p.passenger_name,
        b.booking_time,
        b.fare
    FROM Bookings b
    JOIN Flights f ON f.flight_id = b.flight_id
    JOIN Passengers p ON p.passenger_id = b.passenger_id
    WHERE b.booking_status = 'CONFIRMED'
)
SELECT
    booking_id,
    flight_id,
    flight_number,
    passenger_id,
    passenger_name,
    booking_time,
    fare,
    ROW_NUMBER() OVER (
        PARTITION BY flight_id
        ORDER BY booking_time, booking_id
    ) AS booking_sequence,
    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY booking_time, booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_flight_revenue
FROM FlightBookingReport
ORDER BY flight_id, booking_time, booking_id;


-- =========================================================
-- TASK 5 - CORRELATED SUBQUERY
-- List passengers whose fare is greater than the average
-- confirmed fare for their own flight.
-- The inner query is correlated using flight_id.
-- =========================================================

SELECT
    f.flight_number,
    p.passenger_id,
    p.passenger_name,
    b.fare
FROM Bookings b
JOIN Flights f ON f.flight_id = b.flight_id
JOIN Passengers p ON p.passenger_id = b.passenger_id
WHERE b.booking_status = 'CONFIRMED'
  AND b.fare > (
      SELECT AVG(b2.fare)
      FROM Bookings b2
      WHERE b2.flight_id = b.flight_id
        AND b2.booking_status = 'CONFIRMED'
  )
ORDER BY f.flight_number, b.fare DESC;


