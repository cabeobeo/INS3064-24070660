-- Exercise 1: JOIN Queries
USE join_practice;

-- 1. Orders with customer information
SELECT o.id AS order_id, o.order_date, c.name, c.email
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.id;

-- 2. Products with category name
SELECT p.name AS product, p.price, c.name AS category
FROM products p
JOIN categories c ON p.category_id = c.id;

-- 3. Categories with no products
SELECT c.id, c.name
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
WHERE p.id IS NULL;
