-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 2
-- Question Number: 2.1
-- Practical Title: ER Model for a Campus Placement System
-- ============================================================

/*
ER DESIGN NOTES:
- Entities: Department, Student, Company, Job, Application (associative M:N), Interview
- Key Attributes: dept_id, student_id, company_id, job_id, app_id, interview_id
- Composite Attribute: Student Name (first_name, last_name)
- Multivalued Attribute: Student_Skills table (a student can have multiple skills)
- Derived Attribute: Age (calculated from dob using AGE(dob))
- Cardinalities:
  Department 1 --- N Student
  Company    1 --- N Job
  Student    M --- N Job  (resolved via Application)
  Application 1 --- N Interview
*/

DROP TABLE IF EXISTS Interview, Application, Job, Company, Student_Skills, Student, Department CASCADE;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    cgpa NUMERIC(3,2) CHECK (cgpa BETWEEN 0.00 AND 10.00),
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Student_Skills (
    student_id INT REFERENCES Student(student_id) ON DELETE CASCADE,
    skill VARCHAR(50) NOT NULL,
    PRIMARY KEY (student_id, skill)
);

CREATE TABLE Company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100) UNIQUE NOT NULL,
    industry VARCHAR(80)
);

CREATE TABLE Job (
    job_id INT PRIMARY KEY,
    company_id INT NOT NULL REFERENCES Company(company_id),
    role_title VARCHAR(100) NOT NULL,
    package_lpa NUMERIC(5,2) CHECK (package_lpa > 0)
);

CREATE TABLE Application (
    app_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES Student(student_id),
    job_id INT NOT NULL REFERENCES Job(job_id),
    applied_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'Applied',
    UNIQUE(student_id, job_id)
);

CREATE TABLE Interview (
    interview_id SERIAL PRIMARY KEY,
    app_id INT NOT NULL REFERENCES Application(app_id),
    round_no INT CHECK (round_no >= 1),
    interview_date DATE NOT NULL,
    result VARCHAR(20) CHECK (result IN ('Pending', 'Selected', 'Rejected'))
);