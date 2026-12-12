
-- =========================================
-- TRANSACTION CONTROL LANGUAGE (TCL)
-- File: TCL.sql
-- =========================================

-- 1. Start a transaction
START TRANSACTION;

-- 2. Insert a record
INSERT INTO employees
(employee_id, employee_name, salary)
VALUES (201, 'Rahul', 35000);

-- 3. Commit transaction
COMMIT;

-- 4. Start another transaction
START TRANSACTION;

-- 5. Update employee salary
UPDATE employees
SET salary = 45000
WHERE employee_id = 201;

-- 6. Rollback transaction
ROLLBACK;

-- 7. Start a transaction and create a savepoint
START TRANSACTION;

-- 8. Create a savepoint
SAVEPOINT before_update;

-- 9. Update employee salary
UPDATE employees
SET salary = 50000
WHERE employee_id = 201;

-- 10. Rollback to savepoint
ROLLBACK TO SAVEPOINT before_update;

-- 11. Commit remaining transaction changes
COMMIT;
