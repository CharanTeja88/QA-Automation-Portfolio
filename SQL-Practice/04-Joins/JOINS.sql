
-- =========================================
-- SQL JOINS
-- File: JOINS.sql
-- =========================================

-- 1. INNER JOIN
-- Employees who have matching departments
SELECT
    e.employee_id,
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- 2. LEFT JOIN
-- All employees, including those without a department
SELECT
    e.employee_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

-- 3. RIGHT JOIN
-- All departments, including those without employees
SELECT
    e.employee_name,
    d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

-- 4. FULL OUTER JOIN
-- All employees and departments, matched where possible
SELECT
    e.employee_name,
    d.department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;

-- 5. CROSS JOIN
-- Every possible employee-department combination
SELECT
    e.employee_name,
    d.department_name
FROM employees e
CROSS JOIN departments d;

-- 6. SELF JOIN
-- Employees and their managers
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- 7. Employees without matching departments
SELECT
    e.employee_id,
    e.employee_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- 8. Departments without employees
SELECT
    d.department_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- 9. Employees earning more than 30000
-- with their department names
SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > 30000;

-- 10. Employee and department details sorted by salary
SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.salary DESC;

-- 11. Employees working on projects
SELECT
    e.employee_name,
    p.project_name
FROM employees e
INNER JOIN projects p
ON e.employee_id = p.employee_id;

-- 12. Employees without assigned projects
SELECT
    e.employee_id,
    e.employee_name
FROM employees e
LEFT JOIN projects p
ON e.employee_id = p.employee_id
WHERE p.employee_id IS NULL;

-- 13. Count employees in each department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- 14. Employees and their manager names
SELECT
    e.employee_name,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;
