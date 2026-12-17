-- Creating Hotel Reservation Management System Database.

CREATE DATABASE hotel_reservation_db;
USE hotel_reservation_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(25) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE room_types (
    type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(30) NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity > 0),
    nightly_rate DECIMAL(8,2) NOT NULL CHECK (nightly_rate > 0)
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    type_id INT NOT NULL,
    operational_status ENUM('Ready','Maintenance') NOT NULL DEFAULT 'Ready',
    FOREIGN KEY (type_id) REFERENCES room_types(type_id)
);

CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    booked_rate DECIMAL(8,2) NOT NULL CHECK (booked_rate > 0),
    status ENUM('Confirmed','Staying','Completed','Cancelled') NOT NULL DEFAULT 'Confirmed',
    CHECK (check_out > check_in),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_method ENUM('Cash','Credit Card','Debit Card','Bank Transfer') NOT NULL,
    payment_status ENUM('Pending','Paid','Refunded','Cancelled') NOT NULL DEFAULT 'Pending',
    payment_date DATE,
    CHECK (payment_status NOT IN ('Paid','Refunded') OR payment_date IS NOT NULL),
    FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id)
);

-- A service line records an agreed unit price, not a global service catalogue price.
CREATE TABLE hotel_services (
    reservation_id INT NOT NULL,
    service_name VARCHAR(50) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(8,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (reservation_id, service_name),
    FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id)
);

