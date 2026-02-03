CREATE DATABASE hospital_management_system;
USE hospital_management_system;

CREATE TABLE patient(
	patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    patient_age INT,
    patient_gender VARCHAR(10),
    patient_mobile VARCHAR(15),
    patient_address TEXT,
    registration_date DATE
);

CREATE TABLE department(
	dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE doctors(
	doctor_id INT PRIMARY KEY,
    dept_id INT,
    specialization VARCHAR(100),
    doctor_name VARCHAR(50),
    experience INT,
    doctor_mobile VARCHAR(15),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE appointments(
	app_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    app_date DATE,
    status ENUM("scheduled", "completed", "canceled"),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE treatment(
	treatment_id INT PRIMARY KEY,
	app_id INT,
    diagnosis VARCHAR(100),
    prescription TEXT,
	notes TEXT,
    FOREIGN KEY (app_id) REFERENCES appointments(app_id)
);

CREATE TABLE bills(
	bill_id INT PRIMARY KEY,
    app_id INT,
    total_amount INT,
    pay_status ENUM("paid","pending"),
    FOREIGN KEY (app_id) REFERENCES appointments(app_id)
);

INSERT INTO department (dept_id , dept_name) VALUES
(1,'Cardiology'),
(2,'Orthopedics'),
(3,'Neurology'),
(4,'General Medicine');

INSERT INTO doctors (doctor_id , doctor_name, specialization, experience ,doctor_mobile , dept_id) VALUES
(1,'Dr. Mehta', 'Cardiologist', 12, '9991110001', 1),
(2,'Dr. Rao', 'Orthopedic', 8, '9991110002', 2),
(3,'Dr. Singh', 'Neurologist', 15, '9991110003', 3),
(4,'Dr. Kapoor', 'General Physician', 10, '9991110004', 4),
(5,'Dr. Verma', 'Cardiologist', 7, '9991110005', 1),
(6,'Dr. Nair', 'Orthopedic', 9, '9991110006', 2);

INSERT INTO patient (patient_id ,patient_name, patient_age, patient_gender, patient_mobile, patient_address, registration_date) VALUES
(1,'Aman', 25, 'Male', '8880000001', 'Delhi', '2026-01-01'),
(2,'Riya', 30, 'Female', '8880000002', 'Mumbai', '2026-01-03'),
(3,'Karan', 40, 'Male', '8880000003', 'Pune', '2026-01-04'),
(4,'Sneha', 28, 'Female', '8880000004', 'Chennai', '2026-01-05'),
(5,'Rahul', 35, 'Male', '8880000005', 'Kolkata', '2026-01-07'),
(6,'Neha', 22, 'Female', '8880000006', 'Jaipur', '2026-01-09'),
(7,'Vikas', 50, 'Male', '8880000007', 'Lucknow', '2026-01-10'),
(8,'Pooja', 32, 'Female', '8880000008', 'Bangalore', '2026-01-12');

INSERT INTO appointments (app_id ,patient_id, doctor_id, app_date, status) VALUES
(1,1, 1, '2026-02-01', 'completed'),
(2,2, 2, '2026-02-01', 'completed'),
(3,3, 3, '2026-02-02', 'scheduled'),
(4,4, 4, '2026-02-02', 'completed'),
(5,5, 5, '2026-02-03', 'canceled'),
(6,6, 1, '2026-02-03', 'completed'),
(7,7, 6, '2026-02-04', 'scheduled'),
(8,8, 2, '2026-02-04', 'completed'),
(9,1, 4, '2026-02-05', 'completed'),
(10,2, 3, '2026-02-06', 'scheduled');

INSERT INTO treatment (treatment_id , app_id, diagnosis, prescription, notes) VALUES
(1,1, 'Hypertension', 'Amlodipine', 'Monitor BP'),
(2,2, 'Fracture', 'Calcium + Rest', '6 weeks recovery'),
(3,4, 'Fever', 'Paracetamol', 'Viral infection'),
(4,6, 'Chest Pain', 'ECG + Tests', 'Follow-up needed'),
(5,8, 'Knee Pain', 'Painkillers', 'Physiotherapy suggested'),
(6,9, 'Cold', 'Antihistamine', 'Seasonal allergy');

INSERT INTO bills (bill_id, app_id, total_amount, pay_status) VALUES
(1,1, 1500.00, 'paid'),
(2,2, 3000.00, 'pending'),
(3,4, 800.00, 'paid'),
(4,6, 2000.00, 'paid'),
(5,8, 1200.00, 'pending'),
(6,9, 700.00, 'paid');

# DOCTORS PER DEPARTMENT -->

SELECT dept_name , COUNT(doctor_id) as total_doctors
FROM department as d
JOIN doctors as dc
ON d.dept_id = dc.dept_id
GROUP BY dept_name;

# ALL APPOINTMENTS PER PATIENT -->

SELECT patient_name , COUNT(app_id) as total_appointments
FROM patient as p
JOIN appointments as a
ON p.patient_id = a.patient_id
GROUP BY patient_name;

# PATIENTS PER DOCTOR -->

SELECT doctor_name , COUNT(patient_id) as total_patients
FROM doctors as d
LEFT JOIN appointments as a
ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id , d.doctor_name;

# DOCTOR WITH MOST APPOINTMENTS -->

SELECT doctor_name, COUNT(app_id) as total_appointments
FROM doctors as d
LEFT JOIN appointments as a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_appointments DESC;

# TOTAL REVENUE GENERATED -->

SELECT SUM(total_amount)
FROM bills;

# TOTAL PENDING PAYMENTS -->

SELECT bill_id, total_amount, pay_status
FROM bills
WHERE pay_status = "pending";

# MOST COMMON DIAGNOSIS -->

SELECT diagnosis , COUNT(app_id) as total_diagnosis
FROM treatment
GROUP BY diagnosis
ORDER BY total_diagnosis DESC;

# PATIENT WHO VISITED MORE THAN ONCE -->

SELECT p.patient_name , COUNT(a.patient_id) as total_comings
FROM patient as p
JOIN appointments as a
ON p.patient_id = a.patient_id
GROUP BY patient_name;

# APPOINTMENTS PER DAY -->

SELECT app_date , COUNT(app_id) as total_appointments
FROM appointments
GROUP BY app_date;

# DEPARTMENT GENERATING MOST REVENUE -->

SELECT dept_name , SUM(total_amount) as total_revenue
FROM department as d
JOIN bills as b
ON d.dept_id = b.bill_id
GROUP BY dept_name
ORDER BY total_revenue DESC;