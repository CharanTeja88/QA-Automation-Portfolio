
-- =========================================
-- SQL FILTERING AND OPERATORS
-- File: WHERE.sql
-- =========================================

-- 1. Employees with salary greater than 30000
SELECT *
FROM employees
WHERE salary > 30000;

-- 2. Employees with salary less than 50000
SELECT *
FROM employees
WHERE salary < 50000;

-- 3. Employees with salary equal to 40000
SELECT *
FROM employees
WHERE salary = 40000;

-- 4. Employees whose salary is not 40000
SELECT *
FROM employees
WHERE salary <> 40000;

-- 5. Employees with salary between 30000 and 60000
SELECT *
FROM employees
WHERE salary BETWEEN 30000 AND 60000;

-- 6. Employees belonging to selected departments
SELECT *
FROM employees
WHERE department_id IN (10, 20, 30);

-- 7. Employees not belonging to department 10
SELECT *
FROM employees
WHERE department_id NOT IN (10);

-- 8. Employees whose names start with A
SELECT *
FROM employees
WHERE employee_name LIKE 'A%';

-- 9. Employees whose names end with n
SELECT *
FROM employees
WHERE employee_name LIKE '%n';

-- 10. Employees whose names contain 'an'
SELECT *
FROM employees
WHERE employee_name LIKE '%an%';

-- 11. Employees with salary greater than 30000
-- and belonging to department 10
SELECT *
FROM employees
WHERE salary > 30000
AND department_id = 10;

-- 12. Employees from department 10 or 20
SELECT *
FROM employees
WHERE department_id = 10
OR department_id = 20;

-- 13. Employees whose department is not NULL
SELECT *
FROM employees
WHERE department_id IS NOT NULL;

-- 14. Employees whose department is NULL
SELECT *
FROM employees
WHERE department_id IS NULL;

-- 15. Employees with salary between 30000 and 60000
-- and department 10
SELECT *
FROM employees
WHERE salary BETWEEN 30000 AND 60000
AND department_id = 10;

-- 16. Employees with salary greater than 50000
-- or department 20
SELECT *
FROM employees
WHERE salary > 50000
OR department_id = 20;

-- 17. Employees whose salary is not between 20000 and 40000
SELECT *
FROM employees
WHERE salary NOT BETWEEN 20000 AND 40000;

-- 18. Sort employees by salary in descending order
SELECT *
FROM employees
ORDER BY salary DESC;

-- 19. Sort employees by name in ascending order
SELECT *
FROM employees
ORDER BY employee_name ASC;

-- 20. Employees with salary greater than 25000
SELECT *
FROM employees
WHERE salary >= 25000;
