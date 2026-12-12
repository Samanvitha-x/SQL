USE sql_practice;

-- Common SQL interview patterns (MySQL 8+)
-- 01. All employees
SELECT * FROM employees;
-- 02. Employees ordered by salary descending
SELECT * FROM employees ORDER BY salary DESC;
-- 03. Highest salary
SELECT MAX(salary) FROM employees;
-- 04. Second-highest distinct salary
SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 1;
-- 05. Nth-highest distinct salary (replace N)
SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2;
-- 06. Employee(s) with highest salary
SELECT * FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);
-- 07. Employee(s) with lowest salary
SELECT * FROM employees WHERE salary = (SELECT MIN(salary) FROM employees);
-- 08. Salary above average
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
-- 09. Count employees
SELECT COUNT(*) FROM employees;
-- 10. Count by department
SELECT department_id, COUNT(*) FROM employees GROUP BY department_id;
-- 11. Average salary by department
SELECT department_id, AVG(salary) FROM employees GROUP BY department_id;
-- 12. Departments with more than one employee
SELECT department_id, COUNT(*) AS cnt FROM employees GROUP BY department_id HAVING cnt > 1;
-- 13. Duplicate email values
SELECT email, COUNT(*) FROM employees GROUP BY email HAVING COUNT(*) > 1;
-- 14. Names beginning A
SELECT * FROM employees WHERE employee_name LIKE 'A%';
-- 15. Names ending a
SELECT * FROM employees WHERE employee_name LIKE '%a';
-- 16. Names containing 'ar'
SELECT * FROM employees WHERE employee_name LIKE '%ar%';
-- 17. Employees with NULL department
SELECT * FROM employees WHERE department_id IS NULL;
-- 18. Employees with non-NULL manager
SELECT * FROM employees WHERE manager_id IS NOT NULL;
-- 19. Employees hired in 2023
SELECT * FROM employees WHERE YEAR(hire_date) = 2023;
-- 20. Employees hired in the last 3 years
SELECT * FROM employees WHERE hire_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 YEAR);
-- 21. Employee and department names
SELECT e.employee_name, d.department_name FROM employees e JOIN departments d ON e.department_id = d.department_id;
-- 22. All employees including no department
SELECT e.employee_name, d.department_name FROM employees e LEFT JOIN departments d ON e.department_id = d.department_id;
-- 23. Departments with no employees
SELECT d.* FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id WHERE e.employee_id IS NULL;
-- 24. Employees without a department
SELECT e.* FROM employees e LEFT JOIN departments d ON e.department_id = d.department_id WHERE d.department_id IS NULL;
-- 25. Employee-manager pairs
SELECT e.employee_name, m.employee_name AS manager FROM employees e LEFT JOIN employees m ON e.manager_id = m.employee_id;
-- 26. Employees earning more than their manager
SELECT e.employee_name, e.salary, m.employee_name AS manager, m.salary AS manager_salary
FROM employees e JOIN employees m ON e.manager_id = m.employee_id WHERE e.salary > m.salary;
-- 27. Department-wise maximum salary
SELECT department_id, MAX(salary) FROM employees GROUP BY department_id;
-- 28. Department-wise minimum salary
SELECT department_id, MIN(salary) FROM employees GROUP BY department_id;
-- 29. Department-wise total payroll
SELECT department_id, SUM(salary) FROM employees GROUP BY department_id;
-- 30. Employees at department maximum salary
SELECT e.* FROM employees e JOIN (SELECT department_id, MAX(salary) mx FROM employees GROUP BY department_id) x
ON e.department_id = x.department_id AND e.salary = x.mx;
-- 31. Second-highest salary by department
WITH ranked AS (SELECT employee_name, department_id, salary, DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) r
FROM employees) SELECT * FROM ranked WHERE r = 2;
-- 32. Top 3 salaries
SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 3;
-- 33. Top 3 employees by salary
SELECT * FROM employees ORDER BY salary DESC LIMIT 3;
-- 34. Rank employees by salary
SELECT employee_name, salary, RANK() OVER (ORDER BY salary DESC) rnk FROM employees;
-- 35. Dense rank employees by salary
SELECT employee_name, salary, DENSE_RANK() OVER (ORDER BY salary DESC) rnk FROM employees;
-- 36. Row number by department
SELECT employee_name, department_id, ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) rn FROM employees;
-- 37. Above department average
SELECT e.* FROM employees e WHERE salary > (SELECT AVG(salary) FROM employees x WHERE x.department_id = e.department_id);
-- 38. Below department average
SELECT e.* FROM employees e WHERE salary < (SELECT AVG(salary) FROM employees x WHERE x.department_id = e.department_id);
-- 39. Department average with each employee
SELECT employee_name, department_id, salary, AVG(salary) OVER (PARTITION BY department_id) dept_avg FROM employees;
-- 40. Salary difference from department average
SELECT employee_name, salary, salary - AVG(salary) OVER (PARTITION BY department_id) difference FROM employees;
-- 41. Employees assigned to a project
SELECT DISTINCT e.* FROM employees e JOIN employee_projects ep ON e.employee_id = ep.employee_id;
-- 42. Employees not assigned to projects
SELECT e.* FROM employees e LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id WHERE ep.employee_id IS NULL;
-- 43. Project employee counts
SELECT p.project_name, COUNT(ep.employee_id) cnt FROM projects p LEFT JOIN employee_projects ep ON p.project_id = ep.project_id GROUP BY p.project_id, p.project_name;
-- 44. Projects with more than one employee
SELECT project_id, COUNT(*) cnt FROM employee_projects GROUP BY project_id HAVING cnt > 1;
-- 45. Employee project listing
SELECT e.employee_name, p.project_name FROM employees e JOIN employee_projects ep ON e.employee_id = ep.employee_id JOIN projects p ON ep.project_id = p.project_id;
-- 46. Total project budget
SELECT SUM(budget) FROM projects;
-- 47. Projects above average budget
SELECT * FROM projects WHERE budget > (SELECT AVG(budget) FROM projects);
-- 48. Most recently hired employee
SELECT * FROM employees ORDER BY hire_date DESC LIMIT 1;
-- 49. Earliest hired employee
SELECT * FROM employees ORDER BY hire_date ASC LIMIT 1;
-- 50. Employees hired per year
SELECT YEAR(hire_date) hire_year, COUNT(*) cnt FROM employees GROUP BY YEAR(hire_date);
-- 51. Monthly hires
SELECT YEAR(hire_date) yr, MONTH(hire_date) mon, COUNT(*) cnt FROM employees GROUP BY yr, mon ORDER BY yr, mon;
-- 52. Salary rounded to nearest thousand
SELECT employee_name, ROUND(salary, -3) rounded_salary FROM employees;
-- 53. Annual salary
SELECT employee_name, salary * 12 annual_salary FROM employees;
-- 54. Salary band with CASE
SELECT employee_name, salary, CASE WHEN salary >= 70000 THEN 'High' WHEN salary >= 55000 THEN 'Medium' ELSE 'Low' END band FROM employees;
-- 55. Replace NULL department label
SELECT employee_name, COALESCE(CAST(department_id AS CHAR), 'Unassigned') department FROM employees;
-- 56. Uppercase employee names
SELECT UPPER(employee_name) FROM employees;
-- 57. Name length
SELECT employee_name, CHAR_LENGTH(employee_name) len FROM employees;
-- 58. First three characters of names
SELECT employee_name, LEFT(employee_name, 3) FROM employees;
-- 59. Concatenate name and title
SELECT CONCAT(employee_name, ' - ', job_title) FROM employees;
-- 60. Find names with exactly 4 characters (pattern approximation)
SELECT * FROM employees WHERE employee_name LIKE '____';
-- 61. Employees with same salary
SELECT e1.employee_name, e2.employee_name, e1.salary FROM employees e1 JOIN employees e2 ON e1.salary = e2.salary AND e1.employee_id < e2.employee_id;
-- 62. Salary frequency
SELECT salary, COUNT(*) cnt FROM employees GROUP BY salary ORDER BY cnt DESC;
-- 63. Departments with average salary > 60000
SELECT department_id, AVG(salary) avg_salary FROM employees GROUP BY department_id HAVING AVG(salary) > 60000;
-- 64. Employees in Hyderabad departments
SELECT e.* FROM employees e JOIN departments d ON e.department_id = d.department_id WHERE d.location = 'Hyderabad';
-- 65. Employees in Engineering or Data
SELECT e.* FROM employees e JOIN departments d ON e.department_id = d.department_id WHERE d.department_name IN ('Engineering', 'Data');
-- 66. Departments and employee count including zero
SELECT d.department_name, COUNT(e.employee_id) cnt FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id GROUP BY d.department_id, d.department_name;
-- 67. Employee count with conditional aggregation
SELECT SUM(department_id = 10) dept10_count, SUM(department_id = 20) dept20_count FROM employees;
-- 68. Pivot-style salary totals by department
SELECT SUM(CASE WHEN department_id = 10 THEN salary ELSE 0 END) engineering_pay,
       SUM(CASE WHEN department_id = 20 THEN salary ELSE 0 END) data_pay FROM employees;
-- 69. Employees hired before their manager
SELECT e.employee_name, e.hire_date, m.employee_name manager, m.hire_date manager_hire_date FROM employees e JOIN employees m ON e.manager_id = m.employee_id WHERE e.hire_date < m.hire_date;
-- 70. Employees with no manager
SELECT * FROM employees WHERE manager_id IS NULL;
-- 71. Find records via EXISTS
SELECT d.* FROM departments d WHERE EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id);
-- 72. Find records via NOT EXISTS
SELECT d.* FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id);
-- 73. Employees whose salary is among top salaries
SELECT * FROM employees WHERE salary IN (SELECT salary FROM employees ORDER BY salary DESC LIMIT 3);
-- 74. Remove duplicates conceptually using DISTINCT
SELECT DISTINCT job_title FROM employees;
-- 75. CTE for payroll by department
WITH payroll AS (SELECT department_id, SUM(salary) total FROM employees GROUP BY department_id) SELECT * FROM payroll ORDER BY total DESC;
-- 76. Running salary total by hire date
SELECT employee_name, salary, SUM(salary) OVER (ORDER BY hire_date, employee_id) running_total FROM employees;
-- 77. Previous employee salary in order
SELECT employee_name, salary, LAG(salary) OVER (ORDER BY salary) prev_salary FROM employees;
-- 78. Next employee salary in order
SELECT employee_name, salary, LEAD(salary) OVER (ORDER BY salary) next_salary FROM employees;
-- 79. Difference from previous salary
SELECT employee_name, salary, salary - LAG(salary) OVER (ORDER BY salary) diff FROM employees;
-- 80. First salary in ordered window
SELECT employee_name, salary, FIRST_VALUE(salary) OVER (ORDER BY salary DESC) highest_salary FROM employees;
-- 81. Last salary in ordered window (explicit frame)
SELECT employee_name, salary, LAST_VALUE(salary) OVER (ORDER BY salary ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) lowest_salary FROM employees;
-- 82. Percent rank
SELECT employee_name, salary, PERCENT_RANK() OVER (ORDER BY salary) pct_rank FROM employees;
-- 83. NTILE quartile grouping
SELECT employee_name, salary, NTILE(4) OVER (ORDER BY salary) quartile FROM employees;
-- 84. Find gaps in employee IDs (illustrative)
SELECT a.employee_id + 1 missing_id FROM employees a LEFT JOIN employees b ON b.employee_id = a.employee_id + 1 WHERE b.employee_id IS NULL;
-- 85. Employees hired on weekend
SELECT * FROM employees WHERE DAYOFWEEK(hire_date) IN (1, 7);
-- 86. Number of days employed
SELECT employee_name, DATEDIFF(CURRENT_DATE(), hire_date) days_employed FROM employees;
-- 87. Employees hired this month
SELECT * FROM employees WHERE YEAR(hire_date) = YEAR(CURRENT_DATE()) AND MONTH(hire_date) = MONTH(CURRENT_DATE());
-- 88. Hire date anniversary in current year
SELECT employee_name, DATE_ADD(hire_date, INTERVAL (YEAR(CURRENT_DATE()) - YEAR(hire_date)) YEAR) anniversary FROM employees;
-- 89. Salary as percentage of total payroll
SELECT employee_name, salary, 100 * salary / SUM(salary) OVER () payroll_pct FROM employees;
-- 90. Department salary share
SELECT department_id, SUM(salary) payroll, 100 * SUM(salary) / SUM(SUM(salary)) OVER () payroll_pct FROM employees GROUP BY department_id;
-- 91. Employees with email domain example.com
SELECT * FROM employees WHERE email LIKE '%@example.com';
-- 92. Update salary by percentage (transaction practice; rollback if just testing)
-- START TRANSACTION; UPDATE employees SET salary = salary * 1.05 WHERE department_id = 10; ROLLBACK;
-- 93. Insert a sample employee (choose unused ID)
-- INSERT INTO employees(employee_id, employee_name, salary, hire_date, department_id, job_title) VALUES (99, 'Test User', 40000, CURRENT_DATE(), 30, 'Trainee');
-- 94. Delete sample employee (only if inserted)
-- DELETE FROM employees WHERE employee_id = 99;
-- 95. Create a view for employee summaries
CREATE OR REPLACE VIEW employee_summary AS SELECT employee_id, employee_name, salary, department_id FROM employees;
-- 96. Explain query execution plan
EXPLAIN SELECT * FROM employees WHERE department_id = 10 AND salary > 50000;
-- 97. Find departments where payroll exceeds 100000
SELECT department_id, SUM(salary) payroll FROM employees GROUP BY department_id HAVING SUM(salary) > 100000;
-- 98. Find the median salary (MySQL 8 window approach)
WITH ordered AS (SELECT salary, ROW_NUMBER() OVER (ORDER BY salary) rn, COUNT(*) OVER () cnt FROM employees)
SELECT AVG(salary) median_salary FROM ordered WHERE rn IN (FLOOR((cnt + 1) / 2), FLOOR((cnt + 2) / 2));
-- 99. Find employees tied for second-highest salary
WITH ranked AS (SELECT employee_name, salary, DENSE_RANK() OVER (ORDER BY salary DESC) rnk FROM employees)
SELECT * FROM ranked WHERE rnk = 2;
-- 100. Department-wise top earner(s)
WITH ranked AS (SELECT employee_name, department_id, salary, RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) rnk FROM employees)
SELECT * FROM ranked WHERE rnk = 1;
