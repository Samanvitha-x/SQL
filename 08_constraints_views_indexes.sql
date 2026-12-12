USE sql_practice;

-- Constraints are illustrated in the schema file:
-- PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE.
-- CHECK example (MySQL 8.0.16+):
CREATE TABLE IF NOT EXISTS salary_check_demo (
    id INT PRIMARY KEY,
    salary DECIMAL(10,2),
    CHECK (salary >= 0)
);
DROP TABLE IF EXISTS salary_check_demo;

-- View
CREATE OR REPLACE VIEW employee_department_view AS
SELECT e.employee_id, e.employee_name, e.job_title, d.department_name
FROM employees e LEFT JOIN departments d
ON e.department_id = d.department_id;
SELECT * FROM employee_department_view;

-- Index examples
CREATE INDEX idx_employee_salary ON employees(salary);
CREATE INDEX idx_employee_department_salary ON employees(department_id, salary);
-- DROP INDEX idx_employee_salary ON employees;
-- EXPLAIN SELECT * FROM employees WHERE salary > 60000;
