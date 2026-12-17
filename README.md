# Hotel_Reservation_Management_System_DB
Databases & Big Data

# Hotel Reservation Management System

## Project Overview

This project is a relational database system developed using MySQL Workbench to manage hotel customers, rooms, reservations, payments and additional hotel services.

The project demonstrates database design, relational normalization, SQL queries, data manipulation, stored procedures and triggers.

## Student Information

- Name: Shine Moe Aung
- University: GISMA University of Applied Sciences
- Programme: BSc Computer Science
- Module: B103 – Databases & Big Data

## Technologies Used

- MySQL
- MySQL Workbench
- SQL
- GitHub

## Database Structure

The database is named `hotel_reservation_db` and contains six tables.

| Table | Description |
|---|---|
| customers | Stores customer personal and contact information |
| room_types | Stores room categories, capacity and nightly rates |
| rooms | Stores room numbers and operational status |
| reservations | Stores customer bookings and reservation details |
| payments | Stores payment transactions and payment status |
| hotel_services | Stores additional hotel services and charges |

## Database Normalization

The database is normalized up to Third Normal Form (3NF) to reduce data redundancy, maintain data integrity and prevent modification anomalies.

Primary keys, foreign keys and constraints are used to establish relationships between tables.

## SQL Tasks

| Task | Description | SQL Functions and Keywords |
|---|---|---|
| 1 | Reservation filtering and classification | WHERE, IN, CASE, ORDER BY |
| 2 | Customer and room data integration | INNER JOIN, CONCAT, TRIM, UPPER, SUBSTRING |
| 3 | Identify customers without reservations | LEFT JOIN, IS NULL |
| 4 | Reservation and payment analysis | COUNT, GROUP BY, HAVING, DISTINCT, SUM, AVG, ROUND |
| 5 | Room availability and reservation management | NOT EXISTS, SELF JOIN, UPDATE, INSERT, DELETE |
| 6 | Hotel bill calculation | STORED PROCEDURE, DATEDIFF, SUM, COALESCE, GROUP BY |
| 7 | Automatic payment cancellation | TRIGGER, AFTER UPDATE, OLD, NEW |

## How to Run the Project

1. Download the three SQL files from this GitHub repository.
2. Open MySQL Workbench and connect to the MySQL server.
3. Execute `01_create_database.sql` to create the database and six tables.
4. Execute `02_sample_data.sql` to insert the original sample data.
5. Execute `03_tasks.sql` to perform the seven assessment tasks in order.
6. Review the query results in MySQL Workbench.

Note: Tasks 5 and 7 modify the original data. Restore the original
dataset before repeating these tasks.

## Key Features

- Customer and reservation management
- Room availability checking
- Reservation date modification
- Payment analysis
- Automatic hotel bill calculation
- Automatic cancellation of pending payments

## Future Improvements

- Graphical user interface
- Online hotel booking system
- Advanced payment and refund management
- Improved reservation conflict prevention

## Conclusion

This project demonstrates the practical application of relational database concepts and SQL programming in a hotel reservation environment.

## Video Presentation

Watch the Hotel Reservation Management System Presentation:  https://youtu.be/wd3kRTe_0Mw
