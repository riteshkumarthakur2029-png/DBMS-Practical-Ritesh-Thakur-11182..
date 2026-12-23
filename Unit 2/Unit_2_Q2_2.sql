-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 2
-- Question Number: 2.2
-- Practical Title: Relational Model, Keys & Integrity Constraints
-- ============================================================

DROP TABLE IF EXISTS Student_Response, Question, Exam, Subject, Student CASCADE;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    email VARCHAR(120) UNIQUE NOT NULL,   -- Candidate Key
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_code VARCHAR(15) UNIQUE NOT NULL, -- Candidate Key
    subject_name VARCHAR(100) NOT NULL
);

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY,
    subject_id INT NOT NULL REFERENCES Subject(subject_id),
    exam_date DATE NOT NULL,
    max_marks INT CHECK (max_marks > 0)
);

CREATE TABLE Question (
    question_id INT PRIMARY KEY,
    exam_id INT NOT NULL REFERENCES Exam(exam_id),
    prompt TEXT NOT NULL,
    correct_option CHAR(1) CHECK (correct_option IN ('A', 'B', 'C', 'D'))
);

CREATE TABLE Student_Response (
    response_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id),
    question_id INT NOT NULL REFERENCES Question(question_id),
    selected_option CHAR(1) CHECK (selected_option IN ('A', 'B', 'C', 'D')),
    UNIQUE(student_id, question_id)
);

INSERT INTO Student VALUES (1, 'ritesh@uni.edu', 'Ritesh Thakur');
INSERT INTO Subject VALUES (10, 'CS201', 'DBMS');
INSERT INTO Exam VALUES (100, 10, '2026-12-28', 100);
INSERT INTO Question VALUES (1001, 100, 'Which key uniquely identifies a tuple?', 'A');

-- INVALID CASE 1 (Domain Integrity violation - uncomment to test):
-- INSERT INTO Question VALUES (1002, 100, 'Invalid option?', 'Z');
-- Rejected because CHECK constraint allows only A, B, C, or D.

-- INVALID CASE 2 (Referential Integrity violation - uncomment to test):
-- INSERT INTO Student_Response (student_id, question_id, selected_option) VALUES (999, 1001, 'A');
-- Rejected because student_id 999 does not exist in Student table.