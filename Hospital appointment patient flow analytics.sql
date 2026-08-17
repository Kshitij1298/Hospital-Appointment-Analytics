
-- HOSPITAL APPOINTMENT & PATIENT FLOW ANALYTICS SYSTEM
CREATE DATABASE HospitalAnalyticsDB;
USE HospitalAnalyticsDB;


CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    experience_years INT NOT NULL,
    consultation_fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    CHECK (experience_years >= 0),
    CHECK (consultation_fee > 0)
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(150) UNIQUE,
    city VARCHAR(100),
    registration_date DATE NOT NULL,
    CHECK (gender IN ('Male','Female','Other'))
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    reason VARCHAR(255),
    booking_date DATE NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    CHECK (status IN ('Scheduled','Completed','Cancelled','No-Show'))
);

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    wait_time_minutes INT NOT NULL,
    treatment_notes VARCHAR(500),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    CHECK (wait_time_minutes >= 0)
);

CREATE TABLE Prescriptions (
    prescription_id INT PRIMARY KEY,
    visit_id INT NOT NULL,
    medicine_name VARCHAR(150) NOT NULL,
    dosage VARCHAR(100) NOT NULL,
    duration_days INT NOT NULL,
    FOREIGN KEY (visit_id) REFERENCES Visits(visit_id),
    CHECK (duration_days > 0)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    visit_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (visit_id) REFERENCES Visits(visit_id),
    CHECK (amount > 0),
    CHECK (payment_method IN ('Cash','UPI','Card','Insurance')),
    CHECK (payment_status IN ('Paid','Pending','Refunded'))
);


INSERT INTO Departments VALUES
(1,'Cardiology','Block A - Floor 2'),
(2,'Orthopedics','Block B - Floor 1'),
(3,'Dermatology','Block A - Floor 1'),
(4,'Neurology','Block C - Floor 2'),
(5,'Pediatrics','Block C - Floor 1'),
(6,'General Medicine','Block B - Floor 2');

INSERT INTO Doctors VALUES
(201,'Dr. Anil Mehta','Cardiologist',1,15,1200.00),
(202,'Dr. Rohan Joshi','Orthopedic Surgeon',2,12,1000.00),
(203,'Dr. Priya Sharma','Dermatologist',3,10,900.00),
(204,'Dr. Neeraj Kulkarni','Neurologist',4,18,1500.00),
(205,'Dr. Sneha Patil','Pediatrician',5,8,800.00),
(206,'Dr. Amit Deshmukh','General Physician',6,14,700.00),
(207,'Dr. Kavita Shah','Cardiologist',1,9,1100.00),
(208,'Dr. Rahul Nair','Orthopedic Surgeon',2,7,950.00),
(209,'Dr. Meera Iyer','Neurologist',4,11,1300.00),
(210,'Dr. Pooja Kulkarni','General Physician',6,6,650.00);

INSERT INTO Patients VALUES
(101,'Amit Sharma','Male','1999-04-12','9876500001','amit.sharma@gmail.com','Pune','2026-01-05'),
(102,'Sneha Patil','Female','2001-08-20','9876500002','sneha.patil@gmail.com','Mumbai','2026-01-08'),
(103,'Rahul Joshi','Male','1997-02-14','9876500003','rahul.joshi@gmail.com','Pune','2026-01-10'),
(104,'Priya Shah','Female','1995-11-05','9876500004','priya.shah@gmail.com','Nashik','2026-01-12'),
(105,'Karan Deshmukh','Male','1990-06-18','9876500005','karan.d@gmail.com','Pune','2026-01-15'),
(106,'Neha Kulkarni','Female','2003-03-22','9876500006','neha.k@gmail.com','Mumbai','2026-01-18'),
(107,'Rohit Nair','Male','1988-09-09','9876500007','rohit.nair@gmail.com','Pune','2026-01-20'),
(108,'Simran Joshi','Female','1998-12-01','9876500008','simran.j@gmail.com','Aurangabad','2026-01-22'),
(109,'Vikram Shah','Male','1985-01-25','9876500009','vikram.shah@gmail.com','Pune','2026-01-25'),
(110,'Ananya Patil','Female','2000-07-17','9876500010','ananya.patil@gmail.com','Mumbai','2026-01-28'),
(111,'Sahil Mehta','Male','1993-10-30','9876500011','sahil.mehta@gmail.com','Pune','2026-02-02'),
(112,'Isha Sharma','Female','1996-05-13','9876500012','isha.sharma@gmail.com','Nashik','2026-02-04'),
(113,'Manish Joshi','Male','1989-08-08','9876500013','manish.j@gmail.com','Pune','2026-02-06'),
(114,'Riya Nair','Female','2002-09-21','9876500014','riya.nair@gmail.com','Mumbai','2026-02-10'),
(115,'Arjun Kulkarni','Male','1994-12-12','9876500015','arjun.k@gmail.com','Pune','2026-02-12'),
(116,'Maya Desai','Female','1991-01-16','9876500016','maya.desai@gmail.com','Pune','2026-02-15'),
(117,'Om Patil','Male','2004-06-27','9876500017','om.patil@gmail.com','Satara','2026-02-18'),
(118,'Tanvi Shah','Female','1999-09-14','9876500018','tanvi.shah@gmail.com','Pune','2026-02-20'),
(119,'Aditya Nair','Male','1987-04-03','9876500019','aditya.nair@gmail.com','Mumbai','2026-02-22'),
(120,'Pallavi Mehta','Female','1992-02-28','9876500020','pallavi.mehta@gmail.com','Pune','2026-02-25');

INSERT INTO Appointments VALUES
(1001,101,201,'2026-03-01','09:00:00','Completed','Chest pain','2026-02-25'),
(1002,102,203,'2026-03-01','09:30:00','Completed','Skin allergy','2026-02-26'),
(1003,103,202,'2026-03-02','10:00:00','Completed','Knee pain','2026-02-26'),
(1004,104,204,'2026-03-02','10:30:00','Completed','Migraine','2026-02-27'),
(1005,105,206,'2026-03-03','11:00:00','Completed','Fever','2026-02-28'),
(1006,106,205,'2026-03-03','11:30:00','Completed','Routine checkup','2026-02-28'),
(1007,107,201,'2026-03-04','09:00:00','No-Show','Heart checkup','2026-03-01'),
(1008,108,203,'2026-03-04','09:30:00','Cancelled','Acne','2026-03-01'),
(1009,109,204,'2026-03-05','10:00:00','Completed','Headache','2026-03-02'),
(1010,110,206,'2026-03-05','10:30:00','Completed','Cold and fever','2026-03-02'),
(1011,111,202,'2026-03-06','11:00:00','Completed','Back pain','2026-03-03'),
(1012,112,205,'2026-03-06','11:30:00','Completed','Child vaccination','2026-03-03'),
(1013,113,201,'2026-03-07','09:00:00','Completed','Blood pressure','2026-03-04'),
(1014,114,203,'2026-03-07','09:30:00','No-Show','Skin rash','2026-03-04'),
(1015,115,204,'2026-03-08','10:00:00','Completed','Neurological check','2026-03-05'),
(1016,116,206,'2026-03-08','10:30:00','Completed','Diabetes consultation','2026-03-05'),
(1017,117,205,'2026-03-09','11:00:00','Cancelled','Fever','2026-03-06'),
(1018,118,201,'2026-03-09','11:30:00','Completed','Chest discomfort','2026-03-06'),
(1019,119,202,'2026-03-10','09:00:00','Completed','Shoulder pain','2026-03-07'),
(1020,120,204,'2026-03-10','09:30:00','Completed','Memory issues','2026-03-07'),
(1021,101,201,'2026-04-01','09:00:00','Completed','Follow-up','2026-03-25'),
(1022,102,203,'2026-04-02','09:30:00','Completed','Skin allergy follow-up','2026-03-26'),
(1023,103,202,'2026-04-03','10:00:00','No-Show','Knee follow-up','2026-03-27'),
(1024,104,204,'2026-04-04','10:30:00','Completed','Migraine follow-up','2026-03-28'),
(1025,105,206,'2026-04-05','11:00:00','Completed','Fever follow-up','2026-03-29'),
(1026,106,205,'2026-04-06','11:30:00','Completed','Child checkup','2026-03-30'),
(1027,107,201,'2026-04-07','09:00:00','Completed','Cardiology follow-up','2026-03-31'),
(1028,108,203,'2026-04-08','09:30:00','Cancelled','Dermatology follow-up','2026-04-01'),
(1029,109,204,'2026-04-09','10:00:00','Completed','Headache follow-up','2026-04-02'),
(1030,110,206,'2026-04-10','10:30:00','Completed','General checkup','2026-04-03'),
(1031,111,202,'2026-04-11','11:00:00','Completed','Back pain follow-up','2026-04-04'),
(1032,112,205,'2026-04-12','11:30:00','No-Show','Vaccination','2026-04-05'),
(1033,113,201,'2026-04-13','09:00:00','Completed','BP follow-up','2026-04-06'),
(1034,114,203,'2026-04-14','09:30:00','Completed','Skin treatment','2026-04-07'),
(1035,115,204,'2026-04-15','10:00:00','Completed','Neurology follow-up','2026-04-08'),
(1036,116,206,'2026-04-16','10:30:00','Completed','Diabetes follow-up','2026-04-09'),
(1037,117,205,'2026-04-17','11:00:00','Completed','Pediatric checkup','2026-04-10'),
(1038,118,201,'2026-04-18','11:30:00','Completed','Heart follow-up','2026-04-11'),
(1039,119,202,'2026-04-19','09:00:00','Completed','Shoulder follow-up','2026-04-12'),
(1040,120,204,'2026-04-20','09:30:00','Completed','Neurology follow-up','2026-04-13');

INSERT INTO Visits VALUES
(5001,1001,101,201,'2026-03-01','Hypertension','25','ECG advised and lifestyle changes'),
(5002,1002,102,203,'2026-03-01','Skin Allergy','20','Antihistamine prescribed'),
(5003,1003,103,202,'2026-03-02','Knee Pain','40','Physiotherapy advised'),
(5004,1004,104,204,'2026-03-02','Migraine','35','Medication and rest advised'),
(5005,1005,105,206,'2026-03-03','Viral Fever','15','Fluids and rest'),
(5006,1006,106,205,'2026-03-03','Routine Checkup','10','Healthy development'),
(5007,1009,109,204,'2026-03-05','Chronic Headache','50','MRI recommended'),
(5008,1010,110,206,'2026-03-05','Common Cold','18','Medication prescribed'),
(5009,1011,111,202,'2026-03-06','Back Pain','45','Exercise recommended'),
(5010,1012,112,205,'2026-03-06','Vaccination','12','Next dose scheduled'),
(5011,1013,113,201,'2026-03-07','High Blood Pressure','30','BP monitoring advised'),
(5012,1015,115,204,'2026-03-08','Neurological Disorder','55','Further tests advised'),
(5013,1016,116,206,'2026-03-08','Diabetes','28','Diet control advised'),
(5014,1018,118,201,'2026-03-09','Chest Discomfort','32','Cardiac tests advised'),
(5015,1019,119,202,'2026-03-10','Shoulder Pain','38','Physiotherapy advised'),
(5016,1020,120,204,'2026-03-10','Memory Problems','60','Neurological assessment'),
(5017,1021,101,201,'2026-04-01','Hypertension Follow-up','22','Continue medication'),
(5018,1022,102,203,'2026-04-02','Skin Allergy Follow-up','18','Improving'),
(5019,1024,104,204,'2026-04-04','Migraine Follow-up','30','Continue treatment'),
(5020,1025,105,206,'2026-04-05','Viral Fever Follow-up','14','Recovered'),
(5021,1026,106,205,'2026-04-06','Routine Checkup','12','Normal development'),
(5022,1027,107,201,'2026-04-07','Cardiac Follow-up','42','ECG reviewed'),
(5023,1029,109,204,'2026-04-09','Chronic Headache','48','Continue treatment'),
(5024,1030,110,206,'2026-04-10','General Checkup','20','Healthy'),
(5025,1031,111,202,'2026-04-11','Back Pain Follow-up','35','Improving'),
(5026,1033,113,201,'2026-04-13','Blood Pressure Follow-up','27','Medication continued'),
(5027,1034,114,203,'2026-04-14','Skin Rash','25','Topical medication'),
(5028,1035,115,204,'2026-04-15','Neurology Follow-up','52','Further observation'),
(5029,1036,116,206,'2026-04-16','Diabetes Follow-up','25','Sugar levels improved'),
(5030,1037,117,205,'2026-04-17','Pediatric Checkup','15','Normal'),
(5031,1038,118,201,'2026-04-18','Heart Follow-up','34','Continue medication'),
(5032,1039,119,202,'2026-04-19','Shoulder Follow-up','31','Physiotherapy continued'),
(5033,1040,120,204,'2026-04-20','Neurology Follow-up','58','Continue assessment');

INSERT INTO Prescriptions VALUES
(7001,5001,'Amlodipine','5 mg once daily',30),
(7002,5002,'Cetirizine','10 mg once daily',10),
(7003,5003,'Ibuprofen','400 mg twice daily',7),
(7004,5004,'Sumatriptan','50 mg as needed',10),
(7005,5005,'Paracetamol','500 mg three times daily',5),
(7006,5007,'Propranolol','40 mg once daily',30),
(7007,5008,'Paracetamol','500 mg twice daily',5),
(7008,5009,'Diclofenac','50 mg twice daily',7),
(7009,5010,'Vitamin D','1 tablet weekly',30),
(7010,5011,'Amlodipine','5 mg once daily',30),
(7011,5012,'Gabapentin','300 mg once daily',30),
(7012,5013,'Metformin','500 mg twice daily',30),
(7013,5014,'Aspirin','75 mg once daily',30),
(7014,5015,'Diclofenac','50 mg twice daily',7),
(7015,5016,'Donepezil','5 mg once daily',30),
(7016,5017,'Amlodipine','5 mg once daily',30),
(7017,5018,'Cetirizine','10 mg once daily',10),
(7018,5019,'Sumatriptan','50 mg as needed',10),
(7019,5020,'Paracetamol','500 mg twice daily',5),
(7020,5022,'Aspirin','75 mg once daily',30),
(7021,5023,'Propranolol','40 mg once daily',30),
(7022,5025,'Diclofenac','50 mg twice daily',7),
(7023,5026,'Amlodipine','5 mg once daily',30),
(7024,5027,'Hydrocortisone','apply twice daily',7),
(7025,5028,'Gabapentin','300 mg once daily',30),
(7026,5029,'Metformin','500 mg twice daily',30),
(7027,5031,'Aspirin','75 mg once daily',30),
(7028,5032,'Diclofenac','50 mg twice daily',7),
(7029,5033,'Donepezil','5 mg once daily',30);

INSERT INTO Payments VALUES
(9001,101,5001,1200,'2026-03-01','UPI','Paid'),
(9002,102,5002,900,'2026-03-01','Card','Paid'),
(9003,103,5003,1000,'2026-03-02','Cash','Paid'),
(9004,104,5004,1500,'2026-03-02','Insurance','Paid'),
(9005,105,5005,700,'2026-03-03','UPI','Paid'),
(9006,106,5006,800,'2026-03-03','Card','Paid'),
(9007,109,5007,1500,'2026-03-05','Insurance','Paid'),
(9008,110,5008,700,'2026-03-05','UPI','Paid'),
(9009,111,5009,1000,'2026-03-06','Card','Paid'),
(9010,112,5010,800,'2026-03-06','Cash','Paid'),
(9011,113,5011,1200,'2026-03-07','UPI','Paid'),
(9012,115,5012,1500,'2026-03-08','Card','Paid'),
(9013,116,5013,700,'2026-03-08','Insurance','Paid'),
(9014,118,5014,1100,'2026-03-09','UPI','Paid'),
(9015,119,5015,1000,'2026-03-10','Cash','Paid'),
(9016,120,5016,1500,'2026-03-10','Card','Paid'),
(9017,101,5017,1200,'2026-04-01','UPI','Paid'),
(9018,102,5018,900,'2026-04-02','Card','Paid'),
(9019,104,5019,1500,'2026-04-04','Insurance','Paid'),
(9020,105,5020,700,'2026-04-05','UPI','Paid'),
(9021,106,5021,800,'2026-04-06','Cash','Paid'),
(9022,107,5022,1100,'2026-04-07','Card','Paid'),
(9023,109,5023,1500,'2026-04-09','Insurance','Paid'),
(9024,110,5024,700,'2026-04-10','UPI','Pending'),
(9025,111,5025,1000,'2026-04-11','Card','Paid'),
(9026,113,5026,1200,'2026-04-13','UPI','Paid'),
(9027,114,5027,900,'2026-04-14','Cash','Paid'),
(9028,115,5028,1500,'2026-04-15','Card','Paid'),
(9029,116,5029,700,'2026-04-16','Insurance','Paid'),
(9030,117,5030,800,'2026-04-17','UPI','Paid'),
(9031,118,5031,1100,'2026-04-18','Card','Paid'),
(9032,119,5032,1000,'2026-04-19','Cash','Paid'),
(9033,120,5033,1500,'2026-04-20','Card','Paid');

USE HospitalAnalyticsDB;


SELECT * FROM Patients;


-- Doctors by consultation fee
SELECT doctor_name, specialization, consultation_fee
FROM Doctors
ORDER BY consultation_fee DESC;

-- Total patients
SELECT COUNT(*) AS total_patients
FROM Patients;

-- Patients by city
SELECT city, COUNT(*) AS patient_count
FROM Patients
GROUP BY city
ORDER BY patient_count DESC;

-- Appointment status analysis
SELECT status, COUNT(*) AS appointment_count
FROM Appointments
GROUP BY status;

-- Average patient waiting time
SELECT ROUND(AVG(wait_time_minutes), 2) AS average_waiting_time
FROM Visits;

-- Total paid revenue
SELECT SUM(amount) AS total_revenue
FROM Payments
WHERE payment_status = 'Paid';

-- Doctors with departments
SELECT d.doctor_name, d.specialization, dep.department_name
FROM Doctors d
JOIN Departments dep
ON d.department_id = dep.department_id;

-- Appointment report with patient and doctor
SELECT a.appointment_id, p.patient_name, d.doctor_name,
       a.appointment_date, a.appointment_time, a.status
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_date, a.appointment_time;

-- Patient visit history
SELECT p.patient_name, v.visit_date, v.diagnosis, v.wait_time_minutes
FROM Patients p
JOIN Visits v ON p.patient_id = v.patient_id
ORDER BY p.patient_name, v.visit_date;

-- All doctors and their appointment workload
SELECT d.doctor_name, d.specialization,
       COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name, d.specialization
ORDER BY total_appointments DESC;

-- Busiest departments
SELECT dep.department_name,
       COUNT(a.appointment_id) AS total_appointments
FROM Departments dep
JOIN Doctors d ON dep.department_id = d.department_id
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY dep.department_id, dep.department_name
ORDER BY total_appointments DESC;

-- Doctors with highest average waiting time
SELECT d.doctor_name,
       ROUND(AVG(v.wait_time_minutes), 2) AS average_waiting_time
FROM Doctors d
JOIN Visits v ON d.doctor_id = v.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY average_waiting_time DESC;

-- Repeat patients
SELECT p.patient_name, COUNT(v.visit_id) AS visit_count
FROM Patients p
JOIN Visits v ON p.patient_id = v.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(v.visit_id) > 1
ORDER BY visit_count DESC;

-- No-show rate
SELECT ROUND(
    SUM(CASE WHEN status = 'No-Show' THEN 1 ELSE 0 END)
    * 100.0 / COUNT(*), 2
) AS no_show_rate_percentage
FROM Appointments;

-- Cancellation rate
SELECT ROUND(
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END)
    * 100.0 / COUNT(*), 2
) AS cancellation_rate_percentage
FROM Appointments;

-- Revenue by department
SELECT dep.department_name,
       SUM(pay.amount) AS total_revenue
FROM Departments dep
JOIN Doctors d ON dep.department_id = d.department_id
JOIN Visits v ON d.doctor_id = v.doctor_id
JOIN Payments pay ON v.visit_id = pay.visit_id
WHERE pay.payment_status = 'Paid'
GROUP BY dep.department_id, dep.department_name
ORDER BY total_revenue DESC;

-- Pending payments
SELECT p.patient_name, pay.amount,
       pay.payment_date, pay.payment_method
FROM Payments pay
JOIN Patients p ON pay.patient_id = p.patient_id
WHERE pay.payment_status = 'Pending';

-- Top revenue-generating patients
SELECT p.patient_name, SUM(pay.amount) AS total_paid
FROM Patients p
JOIN Payments pay ON p.patient_id = pay.patient_id
WHERE pay.payment_status = 'Paid'
GROUP BY p.patient_id, p.patient_name
ORDER BY total_paid DESC;

-- Duplicate patient phone numbers
SELECT phone, COUNT(*) AS duplicate_count
FROM Patients
GROUP BY phone
HAVING COUNT(*) > 1;

-- Duplicate patient email addresses
SELECT email, COUNT(*) AS duplicate_count
FROM Patients
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- Doctor double-bookings
SELECT doctor_id, appointment_date, appointment_time,
       COUNT(*) AS booking_count
FROM Appointments
GROUP BY doctor_id, appointment_date, appointment_time
HAVING COUNT(*) > 1;

-- Doctors charging above average consultation fee
SELECT doctor_name, specialization, consultation_fee
FROM Doctors
WHERE consultation_fee > (
    SELECT AVG(consultation_fee)
    FROM Doctors
)
ORDER BY consultation_fee DESC;


-- Most frequently prescribed medicines
SELECT medicine_name, COUNT(*) AS prescription_count
FROM Prescriptions
GROUP BY medicine_name
ORDER BY prescription_count DESC;

-- Patients with visits longer than 40 minutes waiting
SELECT p.patient_name, v.visit_date, v.wait_time_minutes
FROM Patients p
JOIN Visits v ON p.patient_id = v.patient_id
WHERE v.wait_time_minutes > 40
ORDER BY v.wait_time_minutes DESC;

-- Final hospital management KPI summary
SELECT
    (SELECT COUNT(*) FROM Patients) AS total_patients,
    (SELECT COUNT(*) FROM Doctors) AS total_doctors,
    (SELECT COUNT(*) FROM Departments) AS total_departments,
    (SELECT COUNT(*) FROM Appointments) AS total_appointments,
    (SELECT COUNT(*) FROM Appointments WHERE status='Completed') AS completed_appointments,
    (SELECT COUNT(*) FROM Appointments WHERE status='Cancelled') AS cancelled_appointments,
    (SELECT COUNT(*) FROM Appointments WHERE status='No-Show') AS no_show_appointments,
    (SELECT ROUND(AVG(wait_time_minutes),2) FROM Visits) AS average_waiting_minutes,
    (SELECT SUM(amount) FROM Payments WHERE payment_status='Paid') AS total_revenue;


