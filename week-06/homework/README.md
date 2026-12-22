# Week 06 – Homework 06: Online Bookstore Database

## Task
Design an online bookstore database in third normal form, with a text ERD, SQL constraints and sample data.

## Files
| File | Purpose |
|---|---|
| `bookstore_erd.md` | Entities, attributes and relationships |
| `bookstore_db.sql` | Normalization notes, tables and sample data |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin, choose **Import**, select `bookstore_db.sql` and run it.

**Warning:** the script deletes any existing database named `bookstore_db`.

## What I built
- Ten related tables with keys and constraints.
- Junction tables for authors and categories.
- Fictional sample data: 8 books, 6 orders, 13 order items and 10 reviews.

## What I learned
- How to apply 1NF, 2NF and 3NF.
- How to resolve many-to-many relationships.
- When to use `CASCADE`, `SET NULL` and `RESTRICT`.

## Problems and how I solved them
- Book prices can change, so each order item keeps the price at purchase time.
- A stored subtotal could become wrong, so it is a generated column.
- The order total repeats information, so I calculate it from the order items.

## Demo video
[<YouTube>](https://youtu.be/Y7JKZMJ0P0M)
