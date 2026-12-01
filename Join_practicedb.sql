CREATE DATABASE join_practice;

USE join_practice;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT
);
INSERT INTO customers VALUES
(1, 'Arun', 'Bangalore'),
(2, 'Priya', 'Mysore'),
(3, 'Rahul', 'Chennai'),
(4, 'Sneha', 'Bangalore'),
(5, 'Kiran', 'Hyderabad'),
(6, 'Meena', 'Mumbai');

INSERT INTO orders VALUES
(101, 1, '2026-01-10'),
(102, 2, '2026-01-12'),
(103, 1, '2026-01-15'),
(104, 3, '2026-01-18'),
(105, 5, '2026-01-20');

INSERT INTO products VALUES
(201, 'Laptop', 55000),
(202, 'Mouse', 500),
(203, 'Keyboard', 1200),
(204, 'Monitor', 12000),
(205, 'Headphones', 2500);

INSERT INTO order_items VALUES
(1, 101, 201, 1),
(2, 101, 202, 2),
(3, 102, 203, 1),
(4, 103, 205, 2),
(5, 104, 204, 1),
(6, 105, 202, 3);
