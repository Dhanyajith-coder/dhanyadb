CREATE DATABASE NULL_PRACTICE;
USE NULL_PRACTICE;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    salary DECIMAL(10,2),
    department_id INT
);
INSERT INTO employees
(employee_id, employee_name, email, phone, salary, department_id)
VALUES
(1, 'Arun', 'arun@gmail.com', '9876543210', 20000, 1),
(2, 'Priya', NULL, '9876543211', NULL, 2),
(3, 'Rahul', 'rahul@gmail.com', NULL, 30000, 1),
(4, 'Sneha', NULL, NULL, NULL, 3),
(5, 'Kiran', 'kiran@gmail.com', '9876543214', 40000, 2),
(6, 'Meena', 'meena@gmail.com', NULL, 25000, NULL),
(7, 'Ajay', NULL, '9876543216', 35000, 1),
(8, 'Divya', 'divya@gmail.com', '9876543217', NULL, 2),
(9, 'Ravi', 'ravi@gmail.com', NULL, 45000, NULL),
(10, 'Anu', NULL, '9876543219', 30000, 3);
-- Write a query to retrieve all students whose email is NULL.

select employee_name 
from employees 
where email is null;

select employee_name 
from employees 
where phone is not null;

SELECT 
COALESCE(email, phone,'Not mentioned') as contact
from employees;

SELECT 
    coalesce(email, 'No Email') AS e_status
FROM employees;

SELECT 
    IFNULL(email, 'No Email') AS email_status
FROM employees;
SELECT NULLIF(10, 10);

SELECT NULLIF(10, 20);

SELECT
    employee_name,
    NULLIF(salary, 30000) AS result
FROM employees;

SELECT
    employee_name,
    salary / NULLIF(salary, 0) AS result
FROM employees;

SELECT
    employee_name,
    salary
FROM employees;

SELECT
    employee_name,
    salary,
    NULLIF(salary, 30000) AS result
FROM employees;

SELECT
    employee_name,salary,
    NULLIF(salary, 0) AS result
FROM employees;

SELECT
    COUNT(*) AS total_rows,
    COUNT(salary) AS salary_count,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees;

SELECT COUNT(DISTINCT department_id) as id
FROM employees;

select department_id from employees;

SELECT department_id, COUNT(*)
FROM employees
GROUP BY department_id;

SELECT *
FROM employees
ORDER BY salary ASC;












