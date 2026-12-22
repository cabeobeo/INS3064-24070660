# Week 04 – Exercises: Database Design

## Task
Create a student database and an online shop database, and design a database for a library.

## Files
| File | Purpose |
|---|---|
| `student_management.sql` | `classes` and `students` tables |
| `shop_db.sql` | `categories` and `products` tables |
| `library_db.sql` | `books`, `readers` and `borrowing_records` tables |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin
3. Choose **Import**, select a `.sql` file and run it.

## Relationships
- One class has many students (`students.class` → `classes.id`).
- One category has many products (`products.category_id` → `categories.id`).
- Readers and books are many-to-many through `borrowing_records`.

```mermaid
erDiagram
    readers ||--o{ borrowing_records : makes
    books ||--o{ borrowing_records : "appears in"
```

## What I built
- Three databases with primary keys, foreign keys and constraints

## What I learned
- How to choose data types and connect tables with foreign keys

## Problems and how I solved them
- A reader can borrow many books and a book can be borrowed many times, so I added a `borrowing_records` table.

## Demo video
[<YouTube>](https://youtu.be/BGDKXJkuXVs)
