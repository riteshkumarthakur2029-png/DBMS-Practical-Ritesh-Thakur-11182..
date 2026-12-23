-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 1
-- Question Number: 1.1
-- Practical Title: University Database Blueprint
-- ============================================================

/*
DATABASE USERS & RESPONSIBILITIES:
1. Database Administrator (DBA): Schema design, backups, security, role management.
2. Faculty: View/update attendance and marks for assigned courses.
3. Student: View own profile, enrolled courses, and grades.
4. Examination Cell: Manage exam schedules, finalize results, generate transcripts.

THREE-SCHEMA ARCHITECTURE:
- External Level (Views): Student_View, Faculty_View, ExamCell_View
- Conceptual Level (Logical Schema): Department, Student, Course, Enrollment tables
- Internal Level (Physical Storage): Indexes, heap files, partitions on disk

DATA INDEPENDENCE:
- Logical Data Independence: Adding a 'email' column to Student does not break
  the existing Student_View or Enrollment queries.
- Physical Data Independence: Creating a B-Tree index on Student(Dept_ID) improves
  speed without changing any SQL queries or table definitions.
*/


DROP TABLE IF EXISTS Enrollment, Course, Student, Department CASCADE;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Enrollment (
    enroll_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES Student(student_id),
    course_id VARCHAR(10) REFERENCES Course(course_id),
    grade CHAR(2),
    UNIQUE(student_id, course_id)
);

-- External Schema Example (View)
CREATE VIEW Student_View AS
SELECT s.student_id, s.name, d.dept_name
FROM Student s
JOIN Department d ON s.dept_id = d.dept_id;

-- Physical Level Example (Index)
CREATE INDEX idx_student_dept ON Student(dept_id);