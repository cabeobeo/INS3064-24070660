# Week 05 – Exercises: SQL Queries

## Task
Practice CRUD operations, filtering, sorting, pagination and simple reporting on a `products` table.

## Files
| File | Purpose |
|---|---|
| `01_crud.sql` | Create, insert, select, update, delete |
| `02_advanced_queries.sql` | Top 5, search, count by category, pagination |
| `03_report.sql` | Totals, inventory value, low stock, price ranking |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin
3. Import the files in order: 01, 02, 03.

Note: `01_crud.sql` resets the `products` table in the `crud_practice` database.

## What I built
- A product table with 10 sample products and queries on it

## What I learned
- `WHERE`, `ORDER BY`, `LIMIT`, `OFFSET`, `GROUP BY` and aggregate functions

## Problems and how I solved them
- After deleting out-of-stock items only 8 products remain, so page 2 of the pagination is empty.

## Demo video
[<YouTube>](https://youtu.be/3ogKwxI1tmI)
