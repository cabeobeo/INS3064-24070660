-- =====================================================
-- Name       : Nguyễn Thị Thanh Hà
-- Student ID : 24070660
-- Assignment : Week 07 - Advanced SQL Queries
-- =====================================================

USE bookstore_db;
SET NAMES utf8mb4;

-- Query 1
-- Books with authors: one row for each book and author pair.
SELECT b.title AS book_title, b.isbn, a.full_name AS author_name
FROM books b
JOIN book_authors ba ON ba.book_id = b.id
JOIN authors a ON a.id = ba.author_id
ORDER BY b.title, a.full_name;


-- Query 2
-- Order details: every order line with its line total, newest orders first.
SELECT o.id AS order_id, c.full_name AS customer_name, o.order_date,
       b.title AS book_title, i.quantity, i.quantity * i.unit_price AS line_total
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN order_items i ON i.order_id = o.id
JOIN books b ON b.id = i.book_id
ORDER BY o.order_date DESC, b.title;

-- Query 3
-- Each book with its publisher and all of its categories.
SELECT b.title AS book_title, p.name AS publisher_name,
       GROUP_CONCAT(c.name ORDER BY c.name SEPARATOR ', ') AS category_names
FROM books b
JOIN publishers p ON p.id = b.publisher_id
LEFT JOIN book_categories bc ON bc.book_id = b.id
LEFT JOIN categories c ON c.id = bc.category_id
GROUP BY b.id, b.title, p.name
ORDER BY b.title;


-- Query 4
-- Sales by book, highest revenue first. Cancelled orders are not sales.
-- Unsold books are shown with 0.
SELECT b.title AS book_title,
       COALESCE(SUM(s.quantity), 0) AS total_quantity,
       COALESCE(SUM(s.subtotal), 0) AS total_revenue
FROM books b
LEFT JOIN (
    SELECT i.book_id, i.quantity, i.subtotal
    FROM order_items i
    JOIN orders o ON o.id = i.order_id
    WHERE o.status <> 'cancelled'
) s ON s.book_id = b.id
GROUP BY b.id, b.title
ORDER BY total_revenue DESC, b.title;


-- Query 5
-- Orders placed and money spent per customer, including customers with no orders.
-- Cancelled orders are counted as placed, but not as money spent.
SELECT c.full_name AS customer_name,
       COUNT(o.id) AS total_orders,
       COALESCE(SUM(CASE WHEN o.status <> 'cancelled' THEN o.total_amount ELSE 0 END), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC, c.full_name;

-- Query 6
-- Books priced above the average book price (subquery).
SELECT title AS book_title, price
FROM books
WHERE price > (SELECT AVG(price) FROM books)
ORDER BY price DESC;

-- Query 7
-- Best-selling author(s) by quantity sold, excluding cancelled orders.
-- A subquery finds the maximum, so tied authors are all returned.
SELECT t.author_name, t.total_quantity
FROM (
    SELECT a.id, a.full_name AS author_name, SUM(i.quantity) AS total_quantity
    FROM authors a
    JOIN book_authors ba ON ba.author_id = a.id
    JOIN order_items i ON i.book_id = ba.book_id
    JOIN orders o ON o.id = i.order_id
    WHERE o.status <> 'cancelled'
    GROUP BY a.id, a.full_name
) t
WHERE t.total_quantity = (
    SELECT MAX(m.total_quantity)
    FROM (
        SELECT SUM(i.quantity) AS total_quantity
        FROM book_authors ba
        JOIN order_items i ON i.book_id = ba.book_id
        JOIN orders o ON o.id = i.order_id
        WHERE o.status <> 'cancelled'
        GROUP BY ba.author_id
    ) m
)
ORDER BY t.author_name;

-- Query 8
-- Customers with more than 2 reviews, counting only ratings of 3 or higher.
SELECT c.full_name AS customer_name, COUNT(r.id) AS review_count
FROM customers c
JOIN reviews r ON r.customer_id = c.id
WHERE r.rating >= 3
GROUP BY c.id, c.full_name
HAVING COUNT(r.id) > 2
ORDER BY review_count DESC, c.full_name;


-- Query 9
-- A view summarising sales and reviews per book. Sales and reviews are grouped
-- separately so that joining them does not multiply the totals.
CREATE OR REPLACE VIEW v_book_sales_summary AS
SELECT b.title AS book_title, b.isbn, p.name AS publisher_name,
       COALESCE(s.total_quantity, 0) AS total_quantity,
       COALESCE(s.total_revenue, 0) AS total_revenue,
       r.average_rating,
       COALESCE(r.review_count, 0) AS review_count
FROM books b
JOIN publishers p ON p.id = b.publisher_id
LEFT JOIN (
    SELECT i.book_id, SUM(i.quantity) AS total_quantity, SUM(i.subtotal) AS total_revenue
    FROM order_items i
    JOIN orders o ON o.id = i.order_id
    WHERE o.status <> 'cancelled'
    GROUP BY i.book_id
) s ON s.book_id = b.id
LEFT JOIN (
    SELECT book_id, ROUND(AVG(rating), 2) AS average_rating, COUNT(id) AS review_count
    FROM reviews
    GROUP BY book_id
) r ON r.book_id = b.id;

SELECT book_title, isbn, publisher_name, total_quantity, total_revenue,
       average_rating, review_count
FROM v_book_sales_summary
ORDER BY total_revenue DESC, book_title;


-- Query 10
-- Monthly revenue for the current year, including months with no sales.
-- UNION ALL builds the 12 months. Cancelled orders are excluded.
SELECT m.month_number,
       MONTHNAME(MAKEDATE(2000, 1) + INTERVAL (m.month_number - 1) MONTH) AS month_name,
       COUNT(DISTINCT o.id) AS order_count,
       COALESCE(SUM(i.quantity), 0) AS total_items,
       COALESCE(SUM(i.subtotal), 0) AS total_revenue
FROM (
    SELECT 1 AS month_number UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL
    SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL
    SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL
    SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12
) m
LEFT JOIN orders o ON MONTH(o.order_date) = m.month_number
    AND YEAR(o.order_date) = YEAR(CURDATE())
    AND o.status <> 'cancelled'
LEFT JOIN order_items i ON i.order_id = o.id
GROUP BY m.month_number
ORDER BY m.month_number;

