USE sql_practice;

-- Stored procedure example
DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(IN p_department_id INT)
BEGIN
    SELECT employee_id, employee_name, salary
    FROM employees
    WHERE department_id = p_department_id;
END //
DELIMITER ;

CALL GetEmployeesByDepartment(10);
-- DROP PROCEDURE GetEmployeesByDepartment;

-- Trigger example: record salary changes
CREATE TABLE IF NOT EXISTS salary_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER before_employee_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_audit(employee_id, old_salary, new_salary)
        VALUES (OLD.employee_id, OLD.salary, NEW.salary);
    END IF;
END //
DELIMITER ;

-- To inspect audit entries:
SELECT * FROM salary_audit;
-- DROP TRIGGER before_employee_salary_update;
