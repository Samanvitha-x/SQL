USE sql_practice;

SELECT COUNT(*) AS employee_count FROM employees;
SELECT COUNT(email) AS employees_with_email FROM employees;
SELECT SUM(salary) AS total_salary FROM employees;
SELECT AVG(salary) AS average_salary FROM employees;
SELECT MIN(salary) AS minimum_salary, MAX(salary) AS maximum_salary FROM employees;

SELECT department_id, COUNT(*) AS employee_count
FROM employees GROUP BY department_id;

SELECT department_id, AVG(salary) AS average_salary
FROM employees GROUP BY department_id;

SELECT department_id, SUM(salary) AS payroll
FROM employees GROUP BY department_id
HAVING SUM(salary) > 100000;

SELECT department_id, COUNT(*) AS headcount
FROM employees
WHERE salary >= 50000
GROUP BY department_id
HAVING COUNT(*) >= 2
ORDER BY headcount DESC;

-- COUNT(DISTINCT ...)
SELECT COUNT(DISTINCT department_id) AS distinct_departments FROM employees;
