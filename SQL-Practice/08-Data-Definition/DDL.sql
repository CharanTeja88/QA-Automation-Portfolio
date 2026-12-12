
-- =========================================
-- DATA DEFINITION LANGUAGE (DDL)
-- File: DDL.sql
-- =========================================

-- 1. CREATE TABLE
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2)
);

-- 2. CREATE TABLE with multiple columns
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- 3. ALTER TABLE - Add a column
ALTER TABLE employees
ADD email VARCHAR(100);

-- 4. ALTER TABLE - Modify a column
-- Oracle syntax
ALTER TABLE employees
MODIFY employee_name VARCHAR2(150);

-- 5. ALTER TABLE - Rename a column
ALTER TABLE employees
RENAME COLUMN email TO employee_email;

-- 6. ALTER TABLE - Drop a column
ALTER TABLE employees
DROP COLUMN employee_email;

-- 7. RENAME TABLE
RENAME employees TO employee_details;

-- 8. TRUNCATE TABLE
-- Removes all records but retains table structure
-- TRUNCATE TABLE employee_details;

-- 9. DROP TABLE
-- Removes the table structure and its data
-- DROP TABLE employee_details;

-- 10. CREATE TABLE using another table's data
CREATE TABLE employee_backup AS
SELECT * FROM employee_details;

-- 11. Create a table using selected columns
CREATE TABLE employee_summary AS
SELECT employee_id, employee_name
FROM employee_details;

-- 12. Create a view
CREATE VIEW employee_view AS
SELECT employee_id, employee_name, salary
FROM employee_details;
