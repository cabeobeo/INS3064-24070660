-- Exercise 3: Reporting
USE crud_practice;

-- Total number of products
SELECT COUNT(*) AS total_products FROM products;

-- Total inventory value
SELECT SUM(price * stock) AS inventory_value FROM products;

-- Almost out of stock
SELECT name, stock FROM products WHERE stock < 10 ORDER BY stock;

-- Rank products by price
SELECT RANK() OVER (ORDER BY price DESC) AS price_rank, name, price
FROM products;
