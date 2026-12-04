-- ==========================================================
-- STEP 1: CREATE & SELECT LOCAL DATABASE
-- ==========================================================
CREATE DATABASE IF NOT EXISTS medical_db;
USE medical_db;

-- ==========================================================
-- STEP 2: CREATE THE 4 TABLES
-- ==========================================================
CREATE TABLE IF NOT EXISTS province_names (
    province_id CHAR(2) PRIMARY KEY,
    province_name VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS patients (
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    gender CHAR(1),
    birth_date DATE,
    city VARCHAR(30),
    province_id CHAR(2),
    allergies VARCHAR(80),
    height DECIMAL(3,0),
    weight DECIMAL(4,0),
    FOREIGN KEY (province_id) REFERENCES province_names(province_id)
);

CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    specialty VARCHAR(25)
);

CREATE TABLE IF NOT EXISTS admissions (
    patient_id INT,
    admission_date DATE,
    discharge_date DATE,
    diagnosis VARCHAR(50),
    attending_doctor_id INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (attending_doctor_id) REFERENCES doctors(doctor_id)
);

-- ==========================================================
-- STEP 3: INSERT SAMPLE DATA (To Test Query #5 Safely)
-- ==========================================================
INSERT IGNORE INTO province_names VALUES ('NS', 'Nova Scotia'), ('ON', 'Ontario');

INSERT IGNORE INTO patients VALUES
(1, 'Donald', 'Waterfield', 'M', '1963-02-12', 'Barrie', 'ON', NULL, 156, 65),
(2, 'Mickey', 'Baasha', 'M', '1981-05-28', 'Dundas', 'ON', 'Sulfa', 185, 76),
(3, 'Jiji', 'Sharma', 'M', '1957-09-05', 'Hamilton', 'ON', NULL, 194, 106);
