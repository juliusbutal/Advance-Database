
USE dental_clinic_one_doctor;

-- 1. DOCTORS (only one row)
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    license_no VARCHAR(20) NOT NULL UNIQUE,
    specialty VARCHAR(80) NOT NULL
);

-- 2. INSURANCE PROVIDERS
CREATE TABLE insurance_providers (
    insurance_id INT AUTO_INCREMENT PRIMARY KEY,
    provider_name VARCHAR(80) NOT NULL,
    coverage_type VARCHAR(50) NOT NULL,
    contact_phone VARCHAR(20) NOT NULL,
    discount_percent DECIMAL(5,2) NOT NULL
);

-- 3. PATIENTS
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    insurance_id INT NOT NULL,
    FOREIGN KEY (insurance_id) REFERENCES insurance_providers(insurance_id)
);

-- 4. PATIENT CONTACTS
CREATE TABLE patient_contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(150) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- 5. EMERGENCY CONTACTS
CREATE TABLE emergency_contacts (
    emergency_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    relationship VARCHAR(30) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- 6. CLINIC ROOMS
CREATE TABLE clinic_rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(30) NOT NULL,
    floor_no TINYINT NOT NULL,
    equipment VARCHAR(100) NOT NULL,
    room_status VARCHAR(20) NOT NULL DEFAULT 'Available'
);

-- 7. TREATMENTS
CREATE TABLE treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_name VARCHAR(80) NOT NULL,
    description VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    duration_minutes INT NOT NULL
);

-- 8. MEDICATIONS
CREATE TABLE medications (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    medication_name VARCHAR(80) NOT NULL,
    form VARCHAR(30) NOT NULL,
    strength VARCHAR(30) NOT NULL,
    stock_qty INT NOT NULL
);

-- 9. APPOINTMENTS
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_datetime DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- 10. DOCTOR SCHEDULES
CREATE TABLE doctor_schedules (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT NOT NULL,
    room_id INT NOT NULL,
    day_of_week VARCHAR(10) NOT NULL,
    time_slot VARCHAR(20) NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (room_id) REFERENCES clinic_rooms(room_id)
);

-- 11. VISITS
CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    visit_date DATE NOT NULL,
    complaint VARCHAR(150) NOT NULL,
    diagnosis VARCHAR(150) NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- 12. VISIT TREATMENTS
CREATE TABLE visit_treatments (
    visit_treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL,
    treatment_id INT NOT NULL,
    tooth_number VARCHAR(10) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id),
    FOREIGN KEY (treatment_id) REFERENCES treatments(treatment_id)
);

-- 13. PRESCRIPTIONS
CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL,
    medication_id INT NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    duration_days INT NOT NULL,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id),
    FOREIGN KEY (medication_id) REFERENCES medications(medication_id)
);

-- 14. INVOICES
CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    invoice_date DATE NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

-- 15. PAYMENTS
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id)
);

INSERT INTO doctors (first_name, last_name, license_no, specialty) VALUES
('Ramon', 'Alvarez', 'DDS-10021', 'General Dentistry');

INSERT INTO insurance_providers (provider_name, coverage_type, contact_phone, discount_percent) VALUES
('PhilCare Health', 'Dental Plan', '028881001', 20.00),
('Maxicare', 'Basic Dental', '028881002', 15.00),
('Intellicare', 'Premium Dental', '028881003', 25.00),
('Medicard', 'Standard Plan', '028881004', 10.00),
('No Insurance', 'Self-Pay', '000000000', 0.00);

INSERT INTO patients (first_name, last_name, birth_date, insurance_id) VALUES
('Liza', 'Navarro', '1990-04-12', 1),
('Carlo', 'Mercado', '1985-09-23', 2),
('Bea', 'Salazar', '2015-02-07', 3),
('Tomas', 'Pineda', '1978-12-30', 4),
('Nina', 'Ocampo', '2001-06-18', 5);

INSERT INTO patient_contacts (patient_id, email, phone, address) VALUES
(1, 'liza.navarro@mail.com', '09171110001', '10 Rizal St, Cebu City'),
(2, 'carlo.mercado@mail.com', '09171110002', '22 Mabini Ave, Mandaue City'),
(3, 'bea.salazar@mail.com', '09171110003', '5 Bonifacio Rd, Talisay City'),
(4, 'tomas.pineda@mail.com', '09171110004', '88 Luna St, Lapu-Lapu City'),
(5, 'nina.ocampo@mail.com', '09171110005', '14 Aguinaldo Ln, Cebu City');

INSERT INTO emergency_contacts (patient_id, contact_name, relationship, phone) VALUES
(1, 'Ben Navarro', 'Husband', '09182220001'),
(2, 'Rita Mercado', 'Wife', '09182220002'),
(3, 'Cora Salazar', 'Mother', '09182220003'),
(4, 'Elsa Pineda', 'Sister', '09182220004'),
(5, 'Victor Ocampo', 'Father', '09182220005');

INSERT INTO clinic_rooms (room_name, floor_no, equipment, room_status) VALUES
('Room 1', 1, 'Dental chair, X-ray unit', 'Available'),
('Room 2', 1, 'Dental chair, suction unit', 'Available'),
('Room 3', 2, 'Dental chair, orthodontic tools', 'Occupied'),
('Room 4', 2, 'Dental chair, endodontic microscope', 'Available'),
('Surgery Room', 2, 'Surgical chair, sterilizer', 'Maintenance');

INSERT INTO treatments (treatment_name, description, price, duration_minutes) VALUES
('Oral Prophylaxis', 'Teeth cleaning and polishing', 800.00, 30),
('Tooth Extraction', 'Removal of a damaged tooth', 1500.00, 45),
('Root Canal', 'Treatment of infected tooth pulp', 6000.00, 90),
('Dental Filling', 'Composite resin filling for cavity', 1200.00, 40),
('Braces Adjustment', 'Monthly orthodontic adjustment', 2000.00, 30);

INSERT INTO medications (medication_name, form, strength, stock_qty) VALUES
('Amoxicillin', 'Capsule', '500 mg', 200),
('Mefenamic Acid', 'Tablet', '500 mg', 350),
('Ibuprofen', 'Tablet', '400 mg', 300),
('Paracetamol', 'Tablet', '500 mg', 500),
('Chlorhexidine Rinse', 'Mouthwash', '0.12%', 80);

-- Every appointment is with doctor 1 (the only doctor)
INSERT INTO appointments (patient_id, doctor_id, appointment_datetime, status) VALUES
(1, 1, '2026-12-01 09:00:00', 'Completed'),
(2, 1, '2026-12-01 10:30:00', 'Completed'),
(3, 1, '2026-12-02 14:00:00', 'Completed'),
(4, 1, '2026-12-03 11:00:00', 'Completed'),
(5, 1, '2026-12-04 15:30:00', 'Scheduled');

INSERT INTO doctor_schedules (doctor_id, room_id, day_of_week, time_slot) VALUES
(1, 1, 'Monday', '09:00-17:00'),
(1, 2, 'Tuesday', '09:00-17:00'),
(1, 3, 'Wednesday', '09:00-17:00'),
(1, 4, 'Thursday', '09:00-17:00'),
(1, 1, 'Friday', '09:00-15:00');

INSERT INTO visits (appointment_id, visit_date, complaint, diagnosis) VALUES
(1, '2026-12-01', 'Routine checkup and cleaning', 'Mild plaque buildup'),
(2, '2026-12-01', 'Severe toothache on lower right', 'Impacted molar'),
(3, '2026-12-02', 'Cavity on front tooth', 'Dental caries'),
(4, '2026-12-03', 'Throbbing pain when chewing', 'Infected pulp'),
(5, '2026-12-04', 'Braces monthly check', 'Normal alignment progress');

INSERT INTO visit_treatments (visit_id, treatment_id, tooth_number, cost) VALUES
(1, 1, 'All', 800.00),
(2, 2, '#32', 1500.00),
(3, 4, '#8', 1200.00),
(4, 3, '#19', 6000.00),
(5, 5, 'All', 2000.00);

INSERT INTO prescriptions (visit_id, medication_id, dosage, duration_days) VALUES
(1, 5, 'Rinse twice daily', 7),
(2, 1, '1 capsule every 8 hours', 7),
(3, 4, '1 tablet every 6 hours as needed', 3),
(4, 2, '1 tablet every 8 hours', 5),
(5, 3, '1 tablet every 8 hours as needed', 3);

INSERT INTO invoices (visit_id, total_amount, invoice_date, payment_status) VALUES
(1, 800.00, '2026-12-01', 'Paid'),
(2, 1500.00, '2026-12-01', 'Paid'),
(3, 1200.00, '2026-12-02', 'Paid'),
(4, 6000.00, '2026-12-03', 'Partial'),
(5, 2000.00, '2026-12-04', 'Unpaid');

INSERT INTO payments (invoice_id, amount_paid, payment_date, payment_method) VALUES
(1, 800.00, '2026-12-01', 'Cash'),
(2, 1500.00, '2026-12-01', 'GCash'),
(3, 1200.00, '2026-12-02', 'Credit Card'),
(4, 3000.00, '2026-12-03', 'Bank Transfer'),
(4, 1000.00, '2026-12-10', 'Cash');
