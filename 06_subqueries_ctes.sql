USE sql_practice;

-- Salary greater than overall average
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Employees earning the maximum salary
SELECT employee_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- IN subquery
SELECT employee_name
FROM employees
WHERE department_id IN (
    SELECT department_id FROM departments WHERE location = 'Hyderabad'
);

-- Correlated subquery: salary above department average
SELECT e.employee_name, e.salary, e.department_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- EXISTS
SELECT d.department_name
FROM departments d
WHERE EXISTS (
    SELECT 1 FROM employees e WHERE e.department_id = d.department_id
);

-- CTE
WITH department_avg AS (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees GROUP BY department_id
)
SELECT e.employee_name, e.salary, da.avg_salary
FROM employees e JOIN department_avg da
ON e.department_id = da.department_id
WHERE e.salary > da.avg_salary;

-- Recursive CTE: reporting hierarchy (MySQL 8+)
WITH RECURSIVE org AS (
    SELECT employee_id, employee_name, manager_id, 0 AS level
    FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, e.employee_name, e.manager_id, org.level + 1
    FROM employees e JOIN org ON e.manager_id = org.employee_id
)
SELECT * FROM org ORDER BY level, employee_id;
