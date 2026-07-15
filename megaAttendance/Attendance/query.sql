CREATE DATABASE IF NOT EXISTS attendance_system;

USE attendance_system;

CREATE TABLE faculties (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    faculty_id INT NOT NULL,
    FOREIGN KEY (faculty_id) REFERENCES faculties (faculty_id) ON DELETE CASCADE ON UPDATE CASCADE
);

SET FOREIGN_KEY_CHECKS = 0;

-- Step 2: Empty the table
TRUNCATE TABLE faculties;

-- Step 3: Turn checks back on immediately
SET FOREIGN_KEY_CHECKS = 1;

TRUNCATE TABLE departments;