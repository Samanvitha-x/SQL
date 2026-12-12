USE sql_practice;

-- DDL: define/modify database structures
CREATE TABLE IF NOT EXISTS practice_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    note VARCHAR(200)
);
ALTER TABLE practice_log ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
-- TRUNCATE TABLE practice_log; -- removes all rows, keeps structure
-- DROP TABLE practice_log;     -- removes table structure and data

-- DML: change data
INSERT INTO practice_log(note) VALUES ('First practice entry');
UPDATE practice_log SET note = 'Updated entry' WHERE log_id = 1;
DELETE FROM practice_log WHERE log_id = 1;

-- DQL: retrieve data
SELECT * FROM employees;

-- TCL: transaction control (transaction-safe tables such as InnoDB)
START TRANSACTION;
UPDATE employees SET salary = salary + 1000 WHERE employee_id = 2;
SAVEPOINT after_raise;
UPDATE employees SET salary = salary + 1000 WHERE employee_id = 3;
ROLLBACK TO after_raise;
COMMIT;
-- ROLLBACK; -- use instead of COMMIT to undo uncommitted changes

-- DCL: permission examples (requires appropriate administrative privileges)
-- CREATE USER 'practice_user'@'localhost' IDENTIFIED BY 'Use-A-Strong-Password';
-- GRANT SELECT ON sql_practice.* TO 'practice_user'@'localhost';
-- REVOKE SELECT ON sql_practice.* FROM 'practice_user'@'localhost';
