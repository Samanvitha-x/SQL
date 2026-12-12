USE sql_practice;

SELECT * FROM employees;
SELECT employee_name, salary FROM employees;
SELECT DISTINCT department_id FROM employees;
SELECT employee_name, salary FROM employees WHERE salary > 60000;
SELECT * FROM employees WHERE department_id = 10 AND salary >= 60000;
SELECT * FROM employees WHERE department_id IN (10, 20);
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 70000;
SELECT * FROM employees WHERE employee_name LIKE 'A%';
SELECT * FROM employees WHERE employee_name LIKE '%a';
SELECT * FROM employees WHERE email IS NOT NULL;
SELECT employee_name, salary AS annual_salary FROM employees;
SELECT employee_name, salary * 12 AS yearly_salary FROM employees;
SELECT * FROM employees ORDER BY salary DESC, employee_name ASC;
SELECT * FROM employees LIMIT 3;
SELECT * FROM employees LIMIT 3 OFFSET 2;
SELECT employee_name, IF(salary >= 70000, 'High', 'Other') AS salary_band FROM employees;
SELECT employee_name,
       CASE WHEN salary >= 70000 THEN 'High'
            WHEN salary >= 55000 THEN 'Medium'
            ELSE 'Entry' END AS salary_band
FROM employees;
