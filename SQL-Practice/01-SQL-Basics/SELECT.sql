
-- =====================================
-- SQL BASICS - SELECT QUERIES
-- =====================================

-- 1. Display all columns and records
SELECT * FROM employees;

-- 2. Display specific columns
SELECT employee_id, employee_name, salary
FROM employees;

-- 3. Display unique department names
SELECT DISTINCT department
FROM employees;

-- 4. Sort employees by salary (highest first)
SELECT *
FROM employees
ORDER BY salary DESC;

-- 5. Display the first 5 records (MySQL syntax)
SELECT *
FROM employees
LIMIT 5;
