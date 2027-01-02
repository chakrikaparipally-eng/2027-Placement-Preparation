
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- 1. Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopedics'),
(4, 'Pediatrics'),
(5, 'Dermatology');

-- 2. Doctors
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

INSERT INTO Doctors VALUES
(101, 'Dr. Anil Kumar', 'Cardiologist', 1, 90000),
(102, 'Dr. Priya Sharma', 'Neurologist', 2, 85000),
(103, 'Dr. Rahul Reddy', 'Orthopedic', 3, 75000),
(104, 'Dr. Sneha Rao', 'Pediatrician', 4, 80000),
(105, 'Dr. Kiran Das', 'Dermatologist', 5, 70000);

-- 3. Patients
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    phone VARCHAR(15)
);

INSERT INTO Patients VALUES
(1, 'Arjun', 25, 'Male', 'Hyderabad', '9876543210'),
(2, 'Sneha', 32, 'Female', 'Warangal', '9876543211'),
(3, 'Ravi', 45, 'Male', 'Karimnagar', '9876543212'),
(4, 'Priya', 18, 'Female', 'Hyderabad', '9876543213'),
(5, 'Karthik', 60, 'Male', 'Nizamabad', '9876543214'),
(6, 'Meena', 28, 'Female', 'Khammam', '9876543215'),
(7, 'Suresh', 50, 'Male', 'Hyderabad', '9876543216'),
(8, 'Divya', 35, 'Female', 'Warangal', '9876543217'),
(9, 'Vikram', 12, 'Male', 'Hyderabad', '9876543218'),
(10, 'Ananya', 40, 'Female', 'Nalgonda', '9876543219');

-- 4. Appointments
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments VALUES
(201, 1, 101, '2026-12-01', 'Completed'),
(202, 2, 102, '2026-12-02', 'Completed'),
(203, 3, 103, '2026-12-03', 'Pending'),
(204, 4, 104, '2026-12-04', 'Completed'),
(205, 5, 101, '2026-12-05', 'Cancelled'),
(206, 6, 105, '2026-12-06', 'Completed'),
(207, 7, 102, '2026-12-07', 'Pending'),
(208, 8, 103, '2026-12-08', 'Completed'),
(209, 9, 104, '2026-12-09', 'Completed'),
(210, 10, 105, '2026-12-10', 'Pending');

-- 5. Bills
CREATE TABLE Bills (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

INSERT INTO Bills VALUES
(301, 1, 5000, 'Paid'),
(302, 2, 7500, 'Pending'),
(303, 3, 3000, 'Paid'),
(304, 4, 2500, 'Paid'),
(305, 5, 12000, 'Pending'),
(306, 6, 4000, 'Paid'),
(307, 7, 6000, 'Pending'),
(308, 8, 3500, 'Paid'),
(309, 9, 2000, 'Paid'),
(310, 10, 8000, 'Pending');
-- Display all patient records.
select * from patients;
-- Find patients who are older than 30.
select patient_name from patients
where age>30;
-- Display all female patients.
select patient_name,patient_id from patients
where gender="Female"
group by patient_id;
-- Find patients who live in Hyderabad.
select patient_name,city from patients
where city='Hyderabad'
group by patient_name;
-- Display doctors earning more than ₹75,000.
select doctor_name,salary from Doctors
where salary >75000;
-- Find the total number of patients.
SELECT COUNT(*) AS total_patients
FROM patients;
-- Find the average age of all patients.
SELECT AVG(age) AS average_age
FROM patients;
-- Display patients whose bills are still pending.
select p.patient_id,p.patient_name ,b.payment_status
from patients p
inner join Bills b
on p.patient_id=b.patient_id
where b.payment_status="Pending";
-- Display patient names along with their appointment status.
select p.patient_name,a.status
from patients p
inner join Appointments a
on p.patient_id=a.patient_id;
-- Find the total number of appointments handled by each doctor.
SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
INNER JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name;