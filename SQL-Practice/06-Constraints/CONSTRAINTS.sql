
-- =========================================
-- SQL CONSTRAINTS
-- File: CONSTRAINTS.sql
-- =========================================

-- 1. Create table with PRIMARY KEY
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- 2. Create table with NOT NULL
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2)
);

-- 3. Create table with UNIQUE constraint
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);

-- 4. Create table with CHECK constraint
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2) CHECK (price > 0)
);

-- 5. Create table with DEFAULT constraint
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

-- 6. Create table with FOREIGN KEY
CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

-- 7. Add a UNIQUE constraint
ALTER TABLE users
ADD CONSTRAINT unique_email UNIQUE (email);

-- 8. Add a CHECK constraint
ALTER TABLE employees
ADD CONSTRAINT check_salary CHECK (salary >= 0);

-- 9. Add a FOREIGN KEY constraint
ALTER TABLE employees
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id)
REFERENCES departments(department_id);

-- 10. Drop a constraint
ALTER TABLE employees
DROP CONSTRAINT check_salary;

-- 11. Add a NOT NULL constraint
-- Syntax may vary by database
ALTER TABLE employees
ALTER COLUMN employee_name SET NOT NULL;

-- 12. Remove a table
-- WARNING: This permanently removes the table structure and data.
-- DROP TABLE employee_details;
