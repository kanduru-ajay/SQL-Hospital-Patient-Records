# Hospital Patient Records Database (MySQL)

A small SQL-only learning project demonstrating relational database design and common SQL queries.

## Features
- Patient and appointment tables
- Primary key and foreign key relationship
- Sample fictional data
- SELECT, WHERE, JOIN, GROUP BY, ORDER BY and aggregate queries
- Update and delete examples

## Requirements
- MySQL Server 8+
- MySQL Workbench or MySQL command-line client

## Run
1. Open MySQL Workbench.
2. Open `sql/01_schema_and_sample_data.sql`.
3. Execute the complete script.
4. Open and execute `sql/02_practice_queries.sql` query by query.

## Database relationship
One patient can have multiple appointments. `appointments.patient_id` references `patients.patient_id`.

## Concepts demonstrated
- Relational database design
- Primary and foreign keys
- INNER JOIN
- Filtering with WHERE
- Grouping with GROUP BY and HAVING
- Aggregate functions
- UPDATE and DELETE

All patient records in this project are fictional sample data. Do not use real patient information.

## Star
If you liked this project please hit with a star on my github profile!!
