USE sql_practice;

-- INNER JOIN: matching rows only
SELECT e.employee_name, d.department_name
FROM employees e INNER JOIN departments d
ON e.department_id = d.department_id;

-- LEFT JOIN: every employee, matching department if available
SELECT e.employee_name, d.department_name
FROM employees e LEFT JOIN departments d
ON e.department_id = d.department_id;

-- RIGHT JOIN: every department, matching employee if available
SELECT e.employee_name, d.department_name
FROM employees e RIGHT JOIN departments d
ON e.department_id = d.department_id;

-- CROSS JOIN: every possible pair
SELECT e.employee_name, d.department_name
FROM employees e CROSS JOIN departments d;

-- SELF JOIN: employee and manager
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM employees e LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- Join across three tables
SELECT e.employee_name, p.project_name, ep.assigned_on
FROM employees e
JOIN employee_projects ep ON e.employee_id = ep.employee_id
JOIN projects p ON ep.project_id = p.project_id;

-- Employees without a department
SELECT e.employee_name
FROM employees e LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- Departments with no employees
SELECT d.department_name
FROM departments d LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;
