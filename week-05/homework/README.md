# Week 05 – Homework 05: University Database Queries

## Task
Write ten commented SQL queries on the Homework 4 database, each with its expected output.

## Files
| File | Purpose |
|---|---|
| `university_queries.sql` | Ten queries with descriptions and expected outputs |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin and import the Homework 4 file `university_db.sql`.
3. Select `university_db`, open the **SQL** tab, paste one query and click **Go**.

## What I built
- Queries using `WHERE`, `ORDER BY`, `LIMIT` and `LIKE`.
- Aggregate queries using `COUNT`, `GROUP BY` and `HAVING`.
- Joins across two and four tables.

## What I learned
- The difference between `WHERE` and `HAVING`.
- Why `LEFT JOIN` keeps rows that have no match.
- How column aliases make results easier to read.

## Problems and how I solved them
- The database has no GPA column, so the comparison query filters on `grade`.
- Vietnamese given names come last, so I sorted by the last word of the full name.
- Equal grades can change the row order, so I added a second sort column.

## Demo video
[<YouTube>](https://youtu.be/SL4dnrM85Vc)
