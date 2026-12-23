-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 3
-- Question Number: 3.1
-- Practical Title: Academic Records - DDL, DML & Constraints
-- ============================================================

DROP TABLE IF EXISTS Enrollment, Course, Faculty, Student, Department CASCADE;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    semester INT CHECK (semester BETWEEN 1 AND 8),
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    dept_id INT NOT NULL REFERENCES Department(dept_id),
    faculty_id INT REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollment (
    enroll_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id) ON DELETE CASCADE,
    course_id VARCHAR(10) NOT NULL REFERENCES Course(course_id),
    grade VARCHAR(2) CHECK (grade IN ('A+', 'A', 'B', 'C', 'D', 'F')),
    UNIQUE(student_id, course_id)
);

INSERT INTO Department VALUES (1, 'CSE'), (2, 'ECE'), (3, 'ME');

INSERT INTO Faculty VALUES
(101, 'Dr. A. Sharma', 1), (102, 'Prof. M. Nair', 1),
(103, 'Dr. R. Rao', 2),    (104, 'Prof. K. Verma', 3);

INSERT INTO Course VALUES
('CS101', 'DBMS', 4, 1, 101),       ('CS102', 'OS', 4, 1, 102),
('EC101', 'Signals', 3, 2, 103),    ('EC102', 'VLSI', 3, 2, 103),
('ME101', 'Thermo', 4, 3, 104),     ('ME102', 'CAD', 3, 3, 104);

INSERT INTO Student VALUES
(1, 'Aarav', 'aarav@uni.edu', 3, 1),   (2, 'Bhavna', 'bhavna@uni.edu', 3, 1),
(3, 'Chirag', 'chirag@uni.edu', 5, 1), (4, 'Divya', 'divya@uni.edu', 3, 2),
(5, 'Eshan', 'eshan@uni.edu', 5, 2),   (6, 'Farah', 'farah@uni.edu', 3, 3),
(7, 'Gaurav', 'gaurav@uni.edu', 5, 3), (8, 'Hina', 'hina@uni.edu', 3, 1);

INSERT INTO Enrollment (student_id, course_id, grade) VALUES
(1,'CS101','A'), (1,'CS102','B'), (2,'CS101','A+'), (2,'CS102','A'),
(3,'CS101','B'), (4,'EC101','A'), (4,'EC102','B'),  (5,'EC101','C'),
(6,'ME101','A'), (6,'ME102','A'), (7,'ME101','B'),  (8,'CS101','A');

-- ALTER, UPDATE, DELETE
ALTER TABLE Student ADD COLUMN city VARCHAR(50) DEFAULT 'Raipur';
UPDATE Enrollment SET grade = 'A' WHERE student_id = 3 AND course_id = 'CS101';
DELETE FROM Enrollment WHERE student_id = 5 AND course_id = 'EC101';

SELECT * FROM Student;
SELECT * FROM Enrollment ORDER BY student_id;