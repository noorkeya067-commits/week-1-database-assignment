
-- Week 1 MySQL Database Assignment
-- Topic: Student Management System

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS student_management_db;

-- 2. Display all databases
SHOW DATABASES;

-- 3. Select the database
USE student_management_db;

-- 4. Create the students table
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT
);

-- 5. Create the courses table
CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE
);

-- 6. Display all tables
SHOW TABLES;

-- 7. Describe the students table
DESCRIBE students;

-- 8. Describe the courses table
DESCRIBE courses;
