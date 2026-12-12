
-- =========================================
-- SQL AGGREGATE FUNCTIONS
-- File: AGGREGATE.sql
-- =========================================

-- 1. Count total employees
SELECT COUNT(*)
FROM employees;

-- 2. Find the highest salary
SELECT MAX(salary)
FROM employees;

-- 3. Find the lowest salary
SELECT MIN(salary)
FROM employees;

-- 4. Calculate total salary
SELECT SUM(salary)
FROM employees;

-- 5. Calculate average salary
SELECT AVG(salary)
FROM employees;

-- 6. Count employees in each department
SELECT department_id, COUNT(*)
FROM employees
GROUP BY department_id;

-- 7. Find average salary in each department
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id;

-- 8. Find maximum salary in each department
SELECT department_id, MAX(salary)
FROM employees
GROUP BY department_id;

-- 9. Find minimum salary in each department
SELECT department_id, MIN(salary)
FROM employees
GROUP BY department_id;

-- 10. Find total salary by department
SELECT department_id, SUM(salary)
FROM employees
GROUP BY department_id;

-- 11. Departments having more than 5 employees
SELECT department_id, COUNT(*)
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5;

-- 12. Departments with average salary above 40000
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 40000;

-- 13. Count employees with non-NULL salaries
SELECT COUNT(salary)
FROM employees;

-- 14. Count unique departments
SELECT COUNT(DISTINCT department_id)
FROM employees;

-- 15. Find total and average salary department-wise
SELECT
    department_id,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;

-- 16. Find departments with total salary above 100000
SELECT department_id, SUM(salary)
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 100000;

-- 17. Count employees with salary greater than 30000
SELECT COUNT(*)
FROM employees
WHERE salary > 30000;

-- 18. Find the second-highest distinct salary
SELECT MAX(salary)
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 19. Count employees by department and job role
SELECT department_id, job_role, COUNT(*)
FROM employees
GROUP BY department_id, job_role;

-- 20. Find overall salary statistics
SELECT
    COUNT(*) AS employee_count,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary,
    AVG(salary) AS average_salary,
    SUM(salary) AS total_salary
FROM employees;
