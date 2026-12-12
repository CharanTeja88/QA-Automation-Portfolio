
-- =========================================
-- SQL SUBQUERIES
-- File: SUBQUERIES.sql
-- =========================================

-- 1. Employees earning more than average salary
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- 2. Employees earning the highest salary
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

-- 3. Employees earning the lowest salary
SELECT *
FROM employees
WHERE salary = (
    SELECT MIN(salary)
    FROM employees
);

-- 4. Employees working in department 10
SELECT *
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_id = 10
);

-- 5. Employees belonging to departments with more than 5 employees
SELECT *
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(*) > 5
);

-- 6. Employees earning more than department average salary
SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department_id = e.department_id
);

-- 7. Second-highest salary
SELECT MAX(salary)
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);

-- 8. Third-highest distinct salary
SELECT MAX(salary)
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees
    )
);

-- 9. Employees who belong to an existing department
SELECT *
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
);

-- 10. Employees who do not belong to an existing department
SELECT *
FROM employees
WHERE department_id NOT IN (
    SELECT department_id
    FROM departments
    WHERE department_id IS NOT NULL
);

-- 11. Find departments having employees
SELECT *
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- 12. Find departments without employees
SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- 13. Employees earning more than employee 101
SELECT *
FROM employees
WHERE salary > (
    SELECT salary
    FROM employees
    WHERE employee_id = 101
);

-- 14. Employees with salary equal to any salary in department 20
SELECT *
FROM employees
WHERE salary IN (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);

-- 15. Find employees in departments whose average salary
-- is greater than 40000
SELECT *
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING AVG(salary) > 40000
);
