# Week 07 – Exercises: JOIN Queries and Reports

## Task
Use JOINs to combine data from several tables and create sales reports.

## Files
| File | Purpose |
|---|---|
| `00_setup.sql` | Creates the `join_practice` database with sample data |
| `01_join_queries.sql` | Orders with customers, products with categories, empty categories |
| `02_reports.sql` | Revenue by category, top 5 customers, unsold products |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin
3. Import `00_setup.sql` once, then run files 01 and 02.

## What I built
- A small sales database with six queries

## What I learned
- `JOIN`, `LEFT JOIN`, `GROUP BY` and `SUM`

## Problems and how I solved them
- A normal `JOIN` hides rows without a match, so I used `LEFT JOIN` with `IS NULL` to find them.

## Demo video
[<YouTube>](https://youtu.be/A35vCaW8Pz8)
