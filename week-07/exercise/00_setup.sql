-- Sample data (run this file once, first)
CREATE DATABASE IF NOT EXISTS join_practice CHARACTER SET utf8mb4;
USE join_practice;

CREATE TABLE categories (id INT PRIMARY KEY, name VARCHAR(50) NOT NULL);
CREATE TABLE products (
    id INT PRIMARY KEY, name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL, category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
CREATE TABLE customers (id INT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(100) NOT NULL);
CREATE TABLE orders (
    id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE order_items (
    order_id INT NOT NULL, product_id INT NOT NULL,
    quantity INT NOT NULL, unit_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO categories VALUES (1,'Electronics'),(2,'Furniture'),(3,'Books'),(4,'Toys');
INSERT INTO products VALUES (1,'Laptop',900,1),(2,'Mouse',25,1),(3,'Desk',150,2),(4,'Chair',110,2),(5,'Novel',15,3),(6,'Monitor',250,1);
INSERT INTO customers VALUES (1,'An','an@example.com'),(2,'Binh','binh@example.com'),(3,'Chi','chi@example.com'),
(4,'Dung','dung@example.com'),(5,'Giang','giang@example.com'),(6,'Ha','ha@example.com');
INSERT INTO orders VALUES (1,1,'2026-12-01'),(2,2,'2026-12-03'),(3,3,'2026-12-05'),(4,4,'2026-12-08'),
(5,5,'2026-12-10'),(6,6,'2026-12-12'),(7,1,'2026-12-15');
INSERT INTO order_items VALUES (1,1,1,900),(1,2,2,25),(2,3,1,150),(3,4,2,110),(4,2,3,25),(5,5,4,15),(6,3,2,150),(7,4,1,110);
