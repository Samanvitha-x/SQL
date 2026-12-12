USE sql_practice;

-- Row number within each department
SELECT employee_name, department_id, salary,
       ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) AS row_num
FROM employees;

-- Rank and dense rank
SELECT employee_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

-- Top two paid employees per department
WITH ranked AS (
    SELECT employee_name, department_id, salary,
           DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS rnk
    FROM employees
)
SELECT * FROM ranked WHERE rnk <= 2;

-- Running total
SELECT employee_name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date, employee_id) AS running_salary_total
FROM employees;

-- Previous and next salary rows
SELECT employee_name, salary,
       LAG(salary) OVER (ORDER BY salary) AS previous_salary,
       LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;

-- Department average alongside each row
SELECT employee_name, department_id, salary,
       AVG(salary) OVER (PARTITION BY department_id) AS department_average
FROM employees;
