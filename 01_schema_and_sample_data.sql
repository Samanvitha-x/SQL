-- MySQL 8.0+ sample schema
CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    salary DECIMAL(10,2),
    hire_date DATE,
    department_id INT,
    manager_id INT,
    job_title VARCHAR(60),
    CONSTRAINT fk_employee_department
      FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_employee_manager
      FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget DECIMAL(12,2),
    start_date DATE
);

CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    assigned_on DATE,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

INSERT INTO departments VALUES
(10, 'Engineering', 'Hyderabad'),
(20, 'Data', 'Bengaluru'),
(30, 'HR', 'Hyderabad'),
(40, 'Finance', 'Pune');

INSERT INTO employees VALUES
(1, 'Asha Rao', 'asha@example.com', 85000, '2021-02-10', 10, NULL, 'Manager'),
(2, 'Ravi Kumar', 'ravi@example.com', 60000, '2022-06-15', 10, 1, 'Developer'),
(3, 'Meera Shah', 'meera@example.com', 72000, '2020-11-20', 20, 1, 'Data Analyst'),
(4, 'Arjun Reddy', 'arjun@example.com', 55000, '2023-01-05', 20, 3, 'SQL Developer'),
(5, 'Neha Das', 'neha@example.com', 48000, '2022-09-12', 30, 1, 'HR Executive'),
(6, 'Kiran Patel', 'kiran@example.com', 72000, '2021-07-01', 10, 1, 'Developer'),
(7, 'Ishita Sen', 'ishita@example.com', 50000, '2024-03-18', NULL, 1, 'Intern'),
(8, 'Vikram Singh', 'vikram@example.com', 65000, '2020-04-22', 40, 1, 'Accountant');

INSERT INTO projects VALUES
(101, 'GeoSafe', 500000, '2024-01-01'),
(102, 'Analytics Platform', 750000, '2023-08-15'),
(103, 'Automation', 250000, '2024-06-01');

INSERT INTO employee_projects VALUES
(2, 101, '2024-01-10'),
(3, 102, '2023-09-01'),
(4, 102, '2023-09-10'),
(6, 101, '2024-02-01'),
(8, 103, '2024-06-05');
