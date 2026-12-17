-- Hotel Reservation Management System | Seven tasks


USE hotel_reservation_db;
-- Expected results refer to the original sample data.

-- Task 1: Filter confirmed and staying reservations and describe their status.
SELECT reservation_id, customer_id, check_in, check_out, status,
       CASE
           WHEN status = 'Confirmed' THEN 'Upcoming booking'
           WHEN status = 'Staying' THEN 'Currently staying'
           ELSE 'Other'
       END AS booking_description
FROM reservations
WHERE status IN ('Confirmed', 'Staying')
ORDER BY check_in ASC;


-- Task 2: Integrate four tables and format customer information.
SELECT b.reservation_id,
       CONCAT(TRIM(c.first_name), ' ', TRIM(c.last_name)) AS full_name,
       UPPER(c.country) AS country,
       SUBSTRING(c.phone, 1, 3) AS phone_prefix,
       r.room_number, t.type_name, b.status
FROM reservations b
INNER JOIN customers c ON b.customer_id = c.customer_id
INNER JOIN rooms r ON b.room_id = r.room_id
INNER JOIN room_types t ON r.type_id = t.type_id
ORDER BY b.reservation_id;


-- Task 3A: Display all customers and matching reservations.
SELECT c.customer_id AS customer_table_id, c.first_name, c.last_name, c.country,
       b.customer_id AS reservation_table_customer_id, b.reservation_id,
       b.check_in, b.check_out, b.status
FROM customers c
LEFT JOIN reservations b ON c.customer_id = b.customer_id
ORDER BY c.customer_id, b.reservation_id;


-- Task 3B: Identify customers without reservations.
SELECT c.customer_id, c.first_name, c.last_name, b.reservation_id,b.check_in, b.check_out, b.status
FROM customers c
LEFT JOIN reservations b ON c.customer_id = b.customer_id
WHERE b.reservation_id IS NULL;


-- Task 4A: Count reservations by status and show groups with at least two bookings.
SELECT status, COUNT(*) AS booking_count 
FROM reservations
GROUP BY status HAVING COUNT(*) >= 2 
ORDER BY booking_count DESC;


-- Task 4B: Analyse paid transactions and distinct payment methods.
SELECT COUNT(*) AS total_transactions,
       COUNT(DISTINCT payment_method) AS unique_payment_methods,
       SUM(amount) AS total_paid,
       ROUND(AVG(amount), 2) AS average_paid
FROM payments 
WHERE payment_status = 'Paid';


-- Task 5A: Find rooms available for 2026-12-21 to 2026-12-23.
SELECT r.room_number, t.type_name, t.nightly_rate, r.operational_status
FROM rooms r JOIN room_types t ON r.type_id = t.type_id
WHERE r.operational_status = 'Ready'
AND NOT EXISTS (
    SELECT 1 FROM reservations b WHERE b.room_id = r.room_id
    AND b.status IN ('Confirmed','Staying','Completed')
    AND b.check_in < '2026-12-23' AND b.check_out > '2026-12-21'
) ORDER BY r.room_number;


-- Task 5B: Thiri requests new dates (22-25 December); keep the same three-night price.
UPDATE reservations b
JOIN rooms r ON r.room_id = b.room_id
LEFT JOIN reservations b2 ON b2.room_id = b.room_id
    AND b2.reservation_id <> b.reservation_id
    AND b2.status IN ('Confirmed','Staying','Completed')
    AND b2.check_in < '2026-12-25' AND b2.check_out > '2026-12-22'
SET b.check_in = '2026-12-22', b.check_out = '2026-12-25'
WHERE b.reservation_id = 2 AND b.status = 'Confirmed'
AND r.operational_status = 'Ready' AND b2.reservation_id IS NULL;
SELECT reservation_id, check_in, check_out FROM reservations WHERE reservation_id = 2;


-- Task 5C: Yuki makes a booking, then an erroneous unpaid booking entry is removed.

INSERT INTO 
reservations (reservation_id,customer_id,room_id,check_in,check_out,booked_rate,status)
VALUES (8,7,7,'2026-12-24','2026-12-26',150,'Confirmed'),
       (9,7,7,'2026-12-28','2026-12-30',150,'Confirmed');
DELETE FROM reservations WHERE reservation_id = 9 AND status = 'Confirmed';
SELECT * FROM reservations WHERE customer_id = 7;




-- Task 6: Create a procedure calculating a non-cancelled booking's room and service bill.
DROP PROCEDURE IF EXISTS GetReservationBill;

DELIMITER //
CREATE PROCEDURE GetReservationBill(IN p_id INT)
BEGIN
    SELECT
        b.reservation_id,
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS full_name,
        DATEDIFF(b.check_out, b.check_in)
            * b.booked_rate AS room_cost,
        COALESCE(s.service_cost, 0) AS service_cost,
        DATEDIFF(b.check_out, b.check_in)
            * b.booked_rate
            + COALESCE(s.service_cost, 0) AS total_bill
    FROM reservations b
    INNER JOIN customers c
        ON b.customer_id = c.customer_id
    LEFT JOIN (
        SELECT reservation_id,
               SUM(quantity * unit_price) AS service_cost
        FROM hotel_services
        GROUP BY reservation_id
    ) s ON b.reservation_id = s.reservation_id
    WHERE b.reservation_id = p_id
    AND b.status <> 'Cancelled';
END //
DELIMITER ;
CALL GetReservationBill(1);


DROP TRIGGER IF EXISTS cancel_pending_payment;

-- Task 7: Automatically cancel pending payment records if a reservation is cancelled.
DELIMITER //
CREATE TRIGGER cancel_pending_payment
AFTER UPDATE ON reservations FOR EACH ROW
BEGIN
    IF NEW.status = 'Cancelled' AND OLD.status <> 'Cancelled' THEN
        UPDATE payments SET payment_status = 'Cancelled'
        WHERE reservation_id = NEW.reservation_id AND payment_status = 'Pending';
    END IF;
END //
DELIMITER ;
UPDATE reservations SET status = 'Cancelled'
WHERE reservation_id = 5 AND status = 'Confirmed';
SELECT b.reservation_id, b.status, p.payment_status
FROM reservations b JOIN payments p ON b.reservation_id = p.reservation_id
WHERE b.reservation_id = 5;






