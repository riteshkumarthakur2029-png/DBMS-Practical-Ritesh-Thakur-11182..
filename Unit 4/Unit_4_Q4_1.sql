-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 4
-- Question Number: 4.1
-- Practical Title: Functional Dependency & Candidate-Key Analyzer
-- ============================================================

/*
RELATION:
UNIVERSITY_RECORD(Student_ID, Student_Name, Dept_ID, Dept_Name,
                  Course_ID, Course_Name, Faculty_ID, Faculty_Name, Grade)

FUNCTIONAL DEPENDENCIES:
1. Student_ID -> Student_Name, Dept_ID
2. Dept_ID -> Dept_Name
3. Course_ID -> Course_Name, Faculty_ID
4. Faculty_ID -> Faculty_Name
5. (Student_ID, Course_ID) -> Grade

ATTRIBUTE CLOSURE:
{Student_ID, Course_ID}+
  = {Student_ID, Course_ID}
  -> {Student_ID, Course_ID, Student_Name, Dept_ID, Course_Name, Faculty_ID, Grade}
  -> {Student_ID, Course_ID, Student_Name, Dept_ID, Dept_Name, Course_Name, Faculty_ID, Faculty_Name, Grade}
  (Covers ALL attributes!)

CANDIDATE KEY: (Student_ID, Course_ID)
PRIMARY KEY:   (Student_ID, Course_ID)
PARTIAL DEPENDENCIES: Student_ID -> Student_Name, Dept_ID; Course_ID -> Course_Name, Faculty_ID
TRANSITIVE DEPENDENCIES: Dept_ID -> Dept_Name; Faculty_ID -> Faculty_Name
*/

DROP TABLE IF EXISTS Enrollment_4_1, Course_4_1, Faculty_4_1, Student_4_1, Dept_4_1 CASCADE;

CREATE TABLE Dept_4_1 (dept_id INT PRIMARY KEY, dept_name VARCHAR(100) NOT NULL);
CREATE TABLE Faculty_4_1 (faculty_id INT PRIMARY KEY, faculty_name VARCHAR(100) NOT NULL);
CREATE TABLE Student_4_1 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    dept_id INT REFERENCES Dept_4_1(dept_id)
);
CREATE TABLE Course_4_1 (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT REFERENCES Faculty_4_1(faculty_id)
);
CREATE TABLE Enrollment_4_1 (
    student_id INT REFERENCES Student_4_1(student_id),
    course_id VARCHAR(10) REFERENCES Course_4_1(course_id),
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id)
);