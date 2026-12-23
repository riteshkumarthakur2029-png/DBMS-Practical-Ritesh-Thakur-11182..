
-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 1
-- Question Number: 1.2
-- Practical Title: Relational Database Design for a Clinic
-- ============================================================

/*
WHY DBMS > INDEPENDENT FILES:
1. Redundancy Control: Patient details are stored once instead of repeated across bills/prescriptions.
2. Consistency: Updating a patient's phone number reflects everywhere automatically.
3. Concurrent Access: Multiple receptionists can book appointments safely using locks/MVCC.
4. Recovery: WAL logging & backups recover data after crashes.

SCHEMA vs INSTANCE:
- Schema: Table structure (columns, data types, constraints) shown in CREATE TABLE below.
- Instance: Actual rows stored at a given time shown in INSERT statements below.
*/

DROP TABLE IF EXISTS Billing, Prescription, Appointment, Doctor, Patient CASCADE;

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    dob DATE
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(80) NOT NULL
);

CREATE TABLE Appointment (
    appt_id SERIAL PRIMARY KEY,
    patient_id INT REFERENCES Patient(patient_id),
    doctor_id INT REFERENCES Doctor(doctor_id),
    appt_date TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled'
);

CREATE TABLE Prescription (
    rx_id SERIAL PRIMARY KEY,
    appt_id INT REFERENCES Appointment(appt_id),
    medicine VARCHAR(150) NOT NULL,
    dosage VARCHAR(80) NOT NULL
);

CREATE TABLE Billing (
    bill_id SERIAL PRIMARY KEY,
    appt_id INT REFERENCES Appointment(appt_id),
    amount NUMERIC(10,2) CHECK (amount >= 0),
    paid BOOLEAN DEFAULT FALSE
);

-- Sample Instance
INSERT INTO Patient VALUES (1, 'Rohan Verma', '9876543210', '2001-05-12'),
                           (2, 'Ananya Das', '9123456780', '1999-11-03');
INSERT INTO Doctor VALUES (101, 'Dr. Meera Nair', 'General Physician'),
                          (102, 'Dr. Aarav Sharma', 'Dermatologist');
INSERT INTO Appointment (patient_id, doctor_id, appt_date) VALUES
    (1, 101, '2026-12-22 10:30:00'),
    (2, 102, '2026-12-22 11:15:00');
INSERT INTO Prescription (appt_id, medicine, dosage) VALUES
    (1, 'Paracetamol 500mg', '1 tab twice daily after food');
INSERT INTO Billing (appt_id, amount, paid) VALUES (1, 500.00, TRUE);

SELECT * FROM Patient;
SELECT * FROM Appointment;