CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    phone VARCHAR(15),
    address VARCHAR(200)
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    experience INT,
    consultation_fee DECIMAL(10,2)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    diagnosis VARCHAR(200),

    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),

    FOREIGN KEY (appointment_id)
    REFERENCES Appointments(appointment_id)
);

INSERT INTO Patients(patient_name, gender, age, phone, address)
VALUES
('Rahul Sharma', 'Male', 25, '9876543210', 'Delhi'),
('Priya Reddy', 'Female', 30, '9123456780', 'Hyderabad'),
('Arjun Kumar', 'Male', 40, '9988776655', 'Chennai');

INSERT INTO Doctors(doctor_name, specialization, experience, consultation_fee)
VALUES
('Dr. Mehta', 'Cardiologist', 10, 800),
('Dr. Anjali', 'Dermatologist', 7, 600),
('Dr. Rao', 'Neurologist', 12, 1000);

INSERT INTO Appointments(patient_id, doctor_id, appointment_date, diagnosis)
VALUES
(1, 1, '2026-05-10', 'Heart Checkup'),
(2, 2, '2026-05-11', 'Skin Allergy'),
(3, 3, '2026-05-12', 'Migraine');

INSERT INTO Billing(appointment_id, total_amount, payment_status)
VALUES
(1, 800, 'Paid'),
(2, 600, 'Pending'),
(3, 1000, 'Paid');

SELECT
    p.patient_name,
    d.doctor_name,
    a.appointment_date
FROM Appointments a
JOIN Patients p
ON a.patient_id = p.patient_id
JOIN Doctors d
ON a.doctor_id = d.doctor_id;