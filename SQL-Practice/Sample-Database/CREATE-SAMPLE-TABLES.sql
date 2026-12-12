
-- =====================================================
-- QA AUTOMATION PORTFOLIO
-- SAMPLE DATABASE CREATION AND INSERTION SCRIPT
-- Database: Oracle SQL
-- File: CREATE-SAMPLE-TABLES.sql
-- Purpose: Create sample tables and insert test data
-- =====================================================


-- =====================================================
-- 1. CREATE DEPARTMENTS TABLE
-- =====================================================

CREATE TABLE departments (
    department_id NUMBER PRIMARY KEY,
    department_name VARCHAR2(100) NOT NULL
);


-- =====================================================
-- 2. CREATE EMPLOYEES TABLE
-- =====================================================

CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    employee_name VARCHAR2(100) NOT NULL,
    salary NUMBER(10,2),
    department_id NUMBER,
    manager_id NUMBER,
    email VARCHAR2(100),
    job_role VARCHAR2(100),

    CONSTRAINT fk_employee_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),

    CONSTRAINT fk_employee_manager
    FOREIGN KEY (manager_id)
    REFERENCES employees(employee_id),

    CONSTRAINT chk_employee_salary
    CHECK (salary >= 0)
);


-- =====================================================
-- 3. CREATE PROJECTS TABLE
-- =====================================================

CREATE TABLE projects (
    project_id NUMBER PRIMARY KEY,
    project_name VARCHAR2(100) NOT NULL,
    employee_id NUMBER,

    CONSTRAINT fk_project_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
);


-- =====================================================
-- 4. CREATE USERS TABLE
-- =====================================================

CREATE TABLE users (
    user_id NUMBER PRIMARY KEY,
    username VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    account_status VARCHAR2(20)
);


-- =====================================================
-- 5. CREATE PRODUCTS TABLE
-- =====================================================

CREATE TABLE products (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100) NOT NULL,
    price NUMBER(10,2),
    stock_quantity NUMBER,

    CONSTRAINT chk_product_price
    CHECK (price > 0),

    CONSTRAINT chk_product_stock
    CHECK (stock_quantity >= 0)
);


-- =====================================================
-- 6. CREATE CUSTOMERS TABLE
-- =====================================================

CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,
    customer_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100),
    city VARCHAR2(100)
);


-- =====================================================
-- 7. CREATE ORDERS TABLE
-- =====================================================

CREATE TABLE orders (
    order_id NUMBER PRIMARY KEY,
    customer_id NUMBER,
    order_date DATE,
    order_status VARCHAR2(30),
    order_amount NUMBER(10,2),
    delivery_date DATE,

    CONSTRAINT fk_order_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- =====================================================
-- 8. CREATE ORDER ITEMS TABLE
-- =====================================================

CREATE TABLE order_items (
    order_item_id NUMBER PRIMARY KEY,
    order_id NUMBER,
    product_id NUMBER,
    quantity NUMBER,
    unit_price NUMBER(10,2),

    CONSTRAINT fk_item_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    CONSTRAINT fk_item_product
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- =====================================================
-- 9. CREATE ACCOUNTS TABLE
-- =====================================================

CREATE TABLE accounts (
    account_id NUMBER PRIMARY KEY,
    account_holder VARCHAR2(100),
    balance NUMBER(10,2),
    account_status VARCHAR2(20) DEFAULT 'ACTIVE'
);


-- =====================================================
-- 10. CREATE EMPLOYEE BACKUP TABLE
-- =====================================================

CREATE TABLE employee_backup AS
SELECT employee_id, employee_name, salary
FROM employees
WHERE 1 = 0;


-- =====================================================
-- INSERT SAMPLE DATA
-- =====================================================


-- =====================================================
-- 11. INSERT DEPARTMENT RECORDS
-- =====================================================

INSERT INTO departments VALUES (10, 'IT');
INSERT INTO departments VALUES (20, 'HR');
INSERT INTO departments VALUES (30, 'Finance');
INSERT INTO departments VALUES (40, 'Marketing');


-- =====================================================
-- 12. INSERT EMPLOYEE RECORDS
-- =====================================================

INSERT INTO employees VALUES
(101, 'Rahul', 60000, 10, NULL, 'rahul@gmail.com', 'Manager');

INSERT INTO employees VALUES
(102, 'Priya', 45000, 20, 101, 'priya@gmail.com', 'HR Executive');

INSERT INTO employees VALUES
(103, 'Kiran', 35000, 10, 101, 'kiran@gmail.com', 'Tester');

INSERT INTO employees VALUES
(104, 'Arun', 55000, 30, 101, 'arun@gmail.com', 'Accountant');

INSERT INTO employees VALUES
(105, 'Sneha', 40000, 20, 102, 'sneha@gmail.com', 'HR Executive');

INSERT INTO employees VALUES
(106, 'Ravi', 25000, 30, 104, 'ravi@gmail.com', 'Analyst');

INSERT INTO employees VALUES
(107, 'Anjali', 70000, 10, 101, 'anjali@gmail.com', 'Developer');

INSERT INTO employees VALUES
(108, 'Manoj', 30000, NULL, 101, 'manoj@gmail.com', 'Support Engineer');


-- =====================================================
-- 13. INSERT PROJECT RECORDS
-- =====================================================

INSERT INTO projects VALUES (1, 'Automation Testing', 103);
INSERT INTO projects VALUES (2, 'Web Application', 107);
INSERT INTO projects VALUES (3, 'Database Testing', 106);
INSERT INTO projects VALUES (4, 'HR Management System', 105);


-- =====================================================
-- 14. INSERT USER RECORDS
-- =====================================================

INSERT INTO users VALUES
(1, 'rahul', 'rahul.user@gmail.com', 'ACTIVE');

INSERT INTO users VALUES
(2, 'priya', 'priya.user@gmail.com', 'ACTIVE');

INSERT INTO users VALUES
(3, 'kiran', 'kiran.user@gmail.com', 'INACTIVE');

INSERT INTO users VALUES
(4, 'sneha', 'sneha.user@gmail.com', 'ACTIVE');


-- =====================================================
-- 15. INSERT PRODUCT RECORDS
-- =====================================================

INSERT INTO products VALUES
(1, 'Laptop', 55000, 10);

INSERT INTO products VALUES
(2, 'Mobile', 25000, 20);

INSERT INTO products VALUES
(3, 'Keyboard', 1500, 50);

INSERT INTO products VALUES
(4, 'Mouse', 800, 40);

INSERT INTO products VALUES
(5, 'Monitor', 12000, 15);


-- =====================================================
-- 16. INSERT CUSTOMER RECORDS
-- =====================================================

INSERT INTO customers VALUES
(1, 'Amit', 'amit@gmail.com', 'Bengaluru');

INSERT INTO customers VALUES
(2, 'Neha', 'neha@gmail.com', 'Hyderabad');

INSERT INTO customers VALUES
(3, 'Vijay', 'vijay@gmail.com', 'Chennai');

INSERT INTO customers VALUES
(4, 'Divya', 'divya@gmail.com', 'Pune');


-- =====================================================
-- 17. INSERT ORDER RECORDS
-- =====================================================

INSERT INTO orders VALUES
(1001, 1, DATE '2026-01-10', 'DELIVERED', 55000, DATE '2026-01-15');

INSERT INTO orders VALUES
(1002, 2, DATE '2026-02-12', 'SHIPPED', 25000, NULL);

INSERT INTO orders VALUES
(1003, 3, DATE '2026-03-05', 'PENDING', 1500, NULL);

INSERT INTO orders VALUES
(1004, 1, DATE '2026-04-20', 'CANCELLED', 800, NULL);

INSERT INTO orders VALUES
(1005, 4, DATE '2026-05-15', 'DELIVERED', 12000, DATE '2026-05-18');


-- =====================================================
-- 18. INSERT ORDER ITEM RECORDS
-- =====================================================

INSERT INTO order_items VALUES
(1, 1001, 1, 1, 55000);

INSERT INTO order_items VALUES
(2, 1002, 2, 1, 25000);

INSERT INTO order_items VALUES
(3, 1003, 3, 1, 1500);

INSERT INTO order_items VALUES
(4, 1004, 4, 1, 800);

INSERT INTO order_items VALUES
(5, 1005, 5, 1, 12000);


-- =====================================================
-- 19. INSERT ACCOUNT RECORDS
-- =====================================================

INSERT INTO accounts VALUES
(1, 'Rahul', 25000, 'ACTIVE');

INSERT INTO accounts VALUES
(2, 'Priya', 40000, 'ACTIVE');

INSERT INTO accounts VALUES
(3, 'Kiran', 15000, 'INACTIVE');


-- =====================================================
-- 20. COMMIT ALL SAMPLE DATA
-- =====================================================

COMMIT;


-- =====================================================
-- 21. VERIFY CREATED TABLES AND DATA
-- =====================================================

SELECT * FROM departments;

SELECT * FROM employees;

SELECT * FROM projects;

SELECT * FROM users;

SELECT * FROM products;

SELECT * FROM customers;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM accounts;

SELECT * FROM employee_backup;


-- =====================================================
-- END OF SAMPLE DATABASE SCRIPT
-- =====================================================
