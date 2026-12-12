
-- =========================================
-- SQL DATA MANIPULATION LANGUAGE (DML)
-- File: DML.sql
-- =========================================

-- 1. Insert one employee
INSERT INTO employees
(employee_id, employee_name, salary, department_id)
VALUES
(101, 'Rahul', 35000, 10);

-- 2. Insert multiple employees
INSERT INTO employees
(employee_id, employee_name, salary, department_id)
VALUES
(102, 'Priya', 40000, 20),
(103, 'Kiran', 45000, 10);

-- 3. Update employee salary
UPDATE employees
SET salary = 50000
WHERE employee_id = 101;

-- 4. Update department for an employee
UPDATE employees
SET department_id = 20
WHERE employee_id = 103;

-- 5. Increase salary by 10%
UPDATE employees
SET salary = salary * 1.10
WHERE department_id = 10;

-- 6. Delete one employee
DELETE FROM employees
WHERE employee_id = 103;

-- 7. Delete employees earning below 20000
DELETE FROM employees
WHERE salary < 20000;

-- 8. Insert data using SELECT
INSERT INTO employee_backup
(employee_id, employee_name, salary)
SELECT employee_id, employee_name, salary
FROM employees;

-- 9. Update employees in a specific department
UPDATE employees
SET salary = salary + 5000
WHERE department_id = 20;

-- 10. Delete all rows from a table
-- WARNING: This removes every row.
-- DELETE FROM employee_backup;

-- 11. Start a transaction
-- Syntax varies by database.
BEGIN;

-- 12. Save transaction changes
COMMIT;

-- 13. Undo uncommitted transaction changes
ROLLBACK;

-- 14. Save a transaction point
SAVEPOINT before_update;

-- 15. Roll back to a savepoint
ROLLBACK TO SAVEPOINT before_update;
