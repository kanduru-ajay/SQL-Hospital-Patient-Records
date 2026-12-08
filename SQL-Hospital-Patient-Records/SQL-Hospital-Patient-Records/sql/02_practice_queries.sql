USE hospital_db;

-- 1. Display all patients
SELECT * FROM patients;

-- 2. Find patients older than 23
SELECT * FROM patients
WHERE age > 23;

-- 3. Sort patients by age, highest first
SELECT * FROM patients
ORDER BY age DESC;

-- 4. Display appointment details with patient names
SELECT p.patient_name, a.doctor_name, a.appointment_date, a.status
FROM patients p
INNER JOIN appointments a
    ON p.patient_id = a.patient_id;

-- 5. Count appointments by status
SELECT status, COUNT(*) AS appointment_count
FROM appointments
GROUP BY status;

-- 6. Find patients with scheduled appointments
SELECT DISTINCT p.patient_id, p.patient_name
FROM patients p
INNER JOIN appointments a
    ON p.patient_id = a.patient_id
WHERE a.status = 'Scheduled';

-- 7. Find patients who have more than one appointment
SELECT p.patient_name, COUNT(a.appointment_id) AS total_appointments
FROM patients p
INNER JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(a.appointment_id) > 1;

-- 8. Count all patients
SELECT COUNT(*) AS total_patients
FROM patients;

-- 9. Update an appointment status (run as a practice operation)
-- UPDATE appointments SET status = 'Completed' WHERE appointment_id = 102;

-- 10. Delete an appointment (run only when you want to test DELETE)
-- DELETE FROM appointments WHERE appointment_id = 105;
