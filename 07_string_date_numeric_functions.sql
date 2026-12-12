USE sql_practice;

-- String functions
SELECT UPPER(employee_name), LOWER(employee_name) FROM employees;
SELECT LENGTH(employee_name), CHAR_LENGTH(employee_name) FROM employees;
SELECT CONCAT(employee_name, ' - ', job_title) AS label FROM employees;
SELECT SUBSTRING(employee_name, 1, 3) FROM employees;
SELECT TRIM('   SQL practice   ') AS trimmed_text;
SELECT REPLACE(job_title, 'Developer', 'Engineer') FROM employees;
SELECT LEFT(employee_name, 2), RIGHT(employee_name, 2) FROM employees;

-- Date functions
SELECT CURRENT_DATE(), CURRENT_TIMESTAMP();
SELECT employee_name, YEAR(hire_date), MONTH(hire_date), DAY(hire_date) FROM employees;
SELECT employee_name, DATEDIFF(CURRENT_DATE(), hire_date) AS days_employed FROM employees;
SELECT DATE_ADD(hire_date, INTERVAL 1 YEAR) AS anniversary FROM employees;
SELECT employee_name FROM employees WHERE hire_date >= '2023-01-01';

-- Numeric and null handling
SELECT ROUND(salary, 0), CEIL(salary), FLOOR(salary), ABS(salary) FROM employees;
SELECT employee_name, COALESCE(department_id, 0) AS dept_or_zero FROM employees;
SELECT NULLIF(10, 10) AS becomes_null;
