# Week 07 – Homework 07: Advanced SQL Queries

## Task
Write ten advanced SQL queries on the Homework 6 bookstore database, with comments and expected outputs.

## Files
| File | Purpose |
|---|---|
| `bookstore_queries.sql` | Ten queries, including the view `v_book_sales_summary` |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin and import the Homework 6 file `bookstore_db.sql`.
3. Select `bookstore_db`, open the **SQL** tab, paste one query and click **Go**.

## What I built
- Multi-table joins and grouped sales reports.
- Subqueries, a `HAVING` filter and a view.
- A 12-month revenue report for the current year.

## What I learned
- How `LEFT JOIN` and `COALESCE` handle missing data.
- How a subquery can keep tied results.
- Why data should be grouped before joining two one-to-many tables.

## Problems and how I solved them
- Cancelled orders would inflate sales, so revenue queries exclude them.
- Joining sales and reviews directly would multiply totals, so I group each one first.
- Months without orders would disappear, so I build all 12 months with `UNION ALL`.

## Demo video
https://youtu.be/GLY9p999gSQ
