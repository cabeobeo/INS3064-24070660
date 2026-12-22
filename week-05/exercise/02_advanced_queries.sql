-- Exercise 2: Advanced Queries
USE crud_practice;

-- 1. Five most expensive products
SELECT * FROM products ORDER BY price DESC LIMIT 5;

-- 2. Search by name
SELECT * FROM products WHERE name LIKE '%phone%';

-- 3. Count products by category
SELECT category, COUNT(*) AS total_products FROM products GROUP BY category;

-- 4. Pagination, 10 per page: OFFSET = (page - 1) * 10
SELECT * FROM products ORDER BY id LIMIT 10 OFFSET 0;  -- page 1
SELECT * FROM products ORDER BY id LIMIT 10 OFFSET 10; -- page 2
