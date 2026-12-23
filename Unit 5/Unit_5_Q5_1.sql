-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 5
-- Question Number: 5.1
-- Practical Title: PL/pgSQL Stored Procedure & Function Toolkit
-- ============================================================

DROP TABLE IF EXISTS Salary_Transaction, Employee CASCADE;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    basic_pay NUMERIC(10,2) CHECK (basic_pay > 0),
    allowances NUMERIC(10,2) DEFAULT 0,
    deductions NUMERIC(10,2) DEFAULT 0
);

CREATE TABLE Salary_Transaction (
    txn_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES Employee(emp_id),
    pay_month VARCHAR(20) NOT NULL,
    net_salary NUMERIC(10,2) NOT NULL,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 'IT', 50000, 10000, 5000),
(2, 'Meera Nair',   'IT', 60000, 12000, 6000),
(3, 'Rohan Verma',  'HR', 40000,  8000, 4000);

-- Stored Function
CREATE OR REPLACE FUNCTION calc_net_salary(p_basic NUMERIC, p_allow NUMERIC, p_deduct NUMERIC)
RETURNS NUMERIC AS $$
BEGIN
    IF p_basic < 0 OR p_allow < 0 OR p_deduct < 0 THEN
        RAISE EXCEPTION 'Salary components cannot be negative';
    END IF;
    RETURN p_basic + p_allow - p_deduct;
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure with Cursor, IF/ELSE, Loop & Exception Handling
CREATE OR REPLACE PROCEDURE process_department_payroll(p_dept VARCHAR, p_month VARCHAR)
LANGUAGE plpgsql AS $$
DECLARE
    rec RECORD;
    cur CURSOR FOR SELECT * FROM Employee WHERE department = p_dept;
    v_net NUMERIC;
BEGIN
    OPEN cur;
    LOOP
        FETCH cur INTO rec;
        EXIT WHEN NOT FOUND;
        v_net := calc_net_salary(rec.basic_pay, rec.allowances, rec.deductions);
        INSERT INTO Salary_Transaction (emp_id, pay_month, net_salary)
        VALUES (rec.emp_id, p_month, v_net);
        RAISE NOTICE 'Processed % -> Net Salary: %', rec.name, v_net;
    END LOOP;
    CLOSE cur;
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Payroll error: %', SQLERRM;
END;
$$;

-- Test Valid Call
CALL process_department_payroll('IT', 'December 2026');
SELECT * FROM Salary_Transaction;