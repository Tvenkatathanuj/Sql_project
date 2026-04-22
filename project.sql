-- Create Database
CREATE DATABASE StudentDB;
USE StudentDB;

-- Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    email VARCHAR(100) UNIQUE
);

-- Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);

-- Enrollments Table (Many-to-Many Relationship)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert Data
INSERT INTO Students VALUES
(1, 'Ram', 20, 'ram@gmail.com'),
(2, 'Sita', 21, 'sita@gmail.com'),
(3, 'John', 22, 'john@gmail.com');

INSERT INTO Courses VALUES
(101, 'Database Systems', 4),
(102, 'Operating Systems', 3),
(103, 'Machine Learning', 4);

INSERT INTO Enrollments (student_id, course_id, grade) VALUES
(1, 101, 'A'),
(1, 102, 'B'),
(2, 101, 'A'),
(2, 103, 'A'),
(3, 102, 'C');

-- 1. Join Query
SELECT s.name, c.course_name, e.grade
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- 2. Aggregate Query
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Enrollments e
JOIN Courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- 3. Subquery
SELECT name FROM Students
WHERE student_id IN (
    SELECT student_id FROM Enrollments WHERE grade = 'A'
);

-- 4. View Creation
CREATE VIEW TopStudents AS
SELECT s.name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.grade = 'A';

-- 5. Index (Performance Optimization)
CREATE INDEX idx_student_name ON Students(name);

-- 6. Stored Procedure
DELIMITER //
CREATE PROCEDURE GetStudentCourses(IN sid INT)
BEGIN
    SELECT s.name, c.course_name
    FROM Enrollments e
    JOIN Students s ON e.student_id = s.student_id
    JOIN Courses c ON e.course_id = c.course_id
    WHERE s.student_id = sid;
END //
DELIMITER ;

-- Call Procedure
CALL GetStudentCourses(1);