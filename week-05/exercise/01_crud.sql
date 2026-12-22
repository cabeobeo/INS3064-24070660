-- Exercise 1: Basic CRUD (run this file first)
CREATE DATABASE IF NOT EXISTS crud_practice CHARACTER SET utf8mb4;
USE crud_practice;

-- Reset the practice table so the file can be run again
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category VARCHAR(50) NOT NULL
);

INSERT INTO products (name, price, stock, category) VALUES
('Laptop', 900.00, 8, 'Electronics'),
('Smartphone', 600.00, 15, 'Electronics'),
('Headphones', 120.00, 0, 'Electronics'),
('Keyboard', 45.00, 30, 'Accessories'),
('Mouse', 25.00, 50, 'Accessories'),
('Monitor', 250.00, 5, 'Electronics'),
('Desk', 150.00, 12, 'Furniture'),
('Chair', 110.00, 0, 'Furniture'),
('Lamp', 30.00, 7, 'Furniture'),
('Backpack', 60.00, 20, 'Accessories');

-- Select products with price > 100
SELECT * FROM products WHERE price > 100;

-- Update a product price
UPDATE products SET price = 850.00 WHERE id = 1;

-- Delete out-of-stock products
DELETE FROM products WHERE stock = 0;
