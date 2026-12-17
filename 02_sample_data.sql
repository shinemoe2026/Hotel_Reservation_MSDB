USE hotel_reservation_db;

INSERT INTO customers (customer_id, first_name, last_name, country, phone, email) VALUES
(1,'Lukas','Weber','Germany','+49-30-5550101','lukas@example.com'),
(2,'Thiri','Aung','Myanmar','+95-9-000000002','thiri@example.com'),
(3,'Mei','Chen','China','+86-10-55500003','mei@example.com'),
(4,'Claire','Martin','France','+33-1-99000004','claire@example.com'),
(5,'Arjun','Patel','India','+91-11-55500005','arjun@example.com'),
(6,'James','Wilson','United Kingdom','+44-7700-900006','james@example.com'),
(7,'Yuki','Tanaka','Japan','+81-3-5550-0007','yuki@example.com');

INSERT INTO room_types (type_id,type_name,capacity,nightly_rate) VALUES
(1,'Single',1,60.00),(2,'Double',2,100.00),(3,'Suite',4,150.00);

INSERT INTO rooms (room_id,room_number,type_id,operational_status) VALUES
(1,'101',1,'Ready'),(2,'102',1,'Ready'),(3,'103',1,'Maintenance'),
(4,'201',2,'Ready'),(5,'202',2,'Ready'),(6,'301',3,'Ready'),(7,'302',3,'Ready');

INSERT INTO reservations (reservation_id,customer_id,room_id,check_in,check_out,booked_rate,status) VALUES
(1,1,1,'2026-12-14','2026-12-18',60,'Staying'),
(2,2,2,'2026-12-20','2026-12-23',60,'Confirmed'),
(3,3,4,'2026-12-15','2026-12-19',100,'Staying'),
(4,4,5,'2026-12-20','2026-12-22',100,'Cancelled'),
(5,5,6,'2026-12-22','2026-12-25',150,'Confirmed'),
(6,6,1,'2026-12-08','2026-12-10',60,'Completed'),
(7,1,5,'2027-01-05','2027-01-07',100,'Confirmed');

INSERT INTO payments (payment_id,reservation_id,amount,payment_method,payment_status,payment_date) VALUES
(1,1,240,'Credit Card','Paid','2026-12-14'),
(2,2,180,'Bank Transfer','Pending',NULL),
(3,3,400,'Debit Card','Paid','2026-12-15'),
(4,4,200,'Credit Card','Refunded','2026-12-12'),
(5,5,450,'Bank Transfer','Pending',NULL),
(6,6,120,'Cash','Paid','2026-12-10');

INSERT INTO hotel_services (reservation_id,service_name,quantity,unit_price) VALUES
(1,'Breakfast',2,15),(1,'Laundry',1,12),
(3,'Breakfast',2,15),(3,'Airport Transfer',1,40),
(6,'Breakfast',1,15);
