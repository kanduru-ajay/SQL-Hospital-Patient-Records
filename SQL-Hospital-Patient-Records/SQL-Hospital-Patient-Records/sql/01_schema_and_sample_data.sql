CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE IF NOT EXISTS patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    contact VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_name VARCHAR(100) NOT NULL,
    appointment_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO patients (patient_id, patient_name, age, gender, contact)
VALUES
(1, 'Ajay Kumar', 22, 'Male', '9000000001'),
(2, 'Rahul Reddy', 25, 'Male', '9000000002'),
(3, 'Priya Sharma', 24, 'Female', '9000000003'),
(4, 'Ananya Rao', 31, 'Female', '9000000004');

INSERT INTO appointments
(appointment_id, patient_id, doctor_name, appointment_date, status)
VALUES
(101, 1, 'Dr. Kumar', '2026-12-08', 'Completed'),
(102, 2, 'Dr. Ravi', '2026-12-09', 'Scheduled'),
(103, 3, 'Dr. Kumar', '2026-12-10', 'Scheduled'),
(104, 1, 'Dr. Meena', '2026-12-15', 'Scheduled'),
(105, 4, 'Dr. Ravi', '2026-12-11', 'Cancelled');
