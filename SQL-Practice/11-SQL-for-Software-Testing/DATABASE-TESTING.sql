
-- =========================================
-- SQL FOR SOFTWARE TESTING
-- File: DATABASE-TESTING.sql
-- =========================================

-- 1. Verify total number of employee records
SELECT COUNT(*) AS total_records
FROM employees;

-- 2. Check duplicate employee IDs
SELECT
    employee_id,
    COUNT(*) AS duplicate_count
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- 3. Check duplicate email addresses
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 4. Verify NULL employee names
SELECT *
FROM employees
WHERE employee_name IS NULL;

-- 5. Verify NULL email addresses
SELECT *
FROM users
WHERE email IS NULL;

-- 6. Check invalid salary values
SELECT *
FROM employees
WHERE salary < 0;

-- 7. Verify employees with invalid department IDs
SELECT e.*
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE e.department_id IS NOT NULL
AND d.department_id IS NULL;

-- 8. Verify employee count department-wise
SELECT
    department_id,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

-- 9. Verify records created within a date range
SELECT *
FROM orders
WHERE order_date BETWEEN '2026-01-01' AND '2026-12-31';

-- 10. Verify order status values
SELECT DISTINCT order_status
FROM orders;

-- 11. Find orders with invalid or unexpected status
SELECT *
FROM orders
WHERE order_status NOT IN (
    'PENDING',
    'CONFIRMED',
    'SHIPPED',
    'DELIVERED',
    'CANCELLED'
);

-- 12. Verify duplicate order IDs
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 13. Verify orders without matching customers
SELECT o.*
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 14. Verify customers without orders
SELECT c.*
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 15. Verify total order amount
SELECT SUM(order_amount) AS total_order_amount
FROM orders;

-- 16. Verify negative or zero order amounts
SELECT *
FROM orders
WHERE order_amount <= 0;

-- 17. Verify product stock values
SELECT *
FROM products
WHERE stock_quantity < 0;

-- 18. Compare expected and actual record counts
-- Replace the expected value with your test requirement.
SELECT
    100 AS expected_count,
    COUNT(*) AS actual_count
FROM employees;

-- 19. Find records created without a valid customer
SELECT o.*
FROM orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM customers c
    WHERE c.customer_id = o.customer_id
);

-- 20. Validate that delivered orders have a delivery date
SELECT *
FROM orders
WHERE order_status = 'DELIVERED'
AND delivery_date IS NULL;

-- 21. Find employees with salaries outside the expected range
SELECT *
FROM employees
WHERE salary NOT BETWEEN 10000 AND 200000;

-- 22. Verify that every employee has a valid department
SELECT e.employee_id, e.employee_name
FROM employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.department_id = e.department_id
);

-- 23. Check duplicate product names
SELECT
    product_name,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_name
HAVING COUNT(*) > 1;

-- 24. Validate order total against item totals
-- Assumes order_items has quantity and unit_price.
SELECT
    order_id,
    SUM(quantity * unit_price) AS calculated_total
FROM order_items
GROUP BY order_id;

-- 25. Check for orphan order items
SELECT oi.*
FROM order_items oi
LEFT JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
