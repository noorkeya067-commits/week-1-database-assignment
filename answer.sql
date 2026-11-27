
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
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT
);

-- Ensure email is mandatory in an existing table
ALTER TABLE students
MODIFY email VARCHAR(100) NOT NULL;

-- 5. Create the courses table
CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE
);

-- 6. Create the enrollments table
CREATE TABLE IF NOT EXISTS enrollments (
    student_id INT,
    course_id INT,
    enrollment_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE
);

-- 7. Update student foreign key
ALTER TABLE enrollments
DROP FOREIGN KEY fk_enrollment_student;

ALTER TABLE enrollments
ADD CONSTRAINT fk_enrollment_student
FOREIGN KEY (student_id)
REFERENCES students(student_id)
ON DELETE CASCADE;

-- 8. Update course foreign key
ALTER TABLE enrollments
DROP FOREIGN KEY fk_enrollment_course;

ALTER TABLE enrollments
ADD CONSTRAINT fk_enrollment_course
FOREIGN KEY (course_id)
REFERENCES courses(course_id)
ON DELETE CASCADE;

-- 9. Insert sample students
INSERT IGNORE INTO students
(first_name, last_name, email, age)
VALUES
('John', 'Kamau', 'john@example.com', 21),
('Mary', 'Wanjiku', 'mary@example.com', 22),
('Peter', 'Otieno', 'peter@example.com', 20);

-- 10. Insert sample courses
INSERT IGNORE INTO courses
(course_name, course_code)
VALUES
('Python Programming', 'PY101'),
('Database Management', 'DB101'),
('Web Development', 'WD101');

-- 11. Link students to courses
-- CURDATE() automatically uses the current date
INSERT IGNORE INTO enrollments
(student_id, course_id, enrollment_date)
SELECT s.student_id, c.course_id, CURDATE()
FROM students s
CROSS JOIN courses c
WHERE
    (s.email = 'john@example.com' AND c.course_code = 'PY101')
    OR
    (s.email = 'john@example.com' AND c.course_code = 'DB101')
    OR
    (s.email = 'mary@example.com' AND c.course_code = 'WD101')
    OR
    (s.email = 'peter@example.com' AND c.course_code = 'PY101');

-- 12. Display all tables
SHOW TABLES;

-- 13. Describe the tables
DESCRIBE students;
DESCRIBE courses;
DESCRIBE enrollments;

-- 14. Display sample records
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

-- 15. Display students and their enrolled courses
SELECT
    students.first_name,
    students.last_name,
    courses.course_name,
    enrollments.enrollment_date
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;

