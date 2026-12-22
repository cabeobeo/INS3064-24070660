# Week 06 – Exercises: Database Design

## Task
Design a database for a blog application and one for a library, including many-to-many relationships.

## Files
| File | Purpose |
|---|---|
| `blog_db.sql` | Users, categories, posts, comments, tags, post_tags |
| `library_design.sql` | Books, authors, book_authors, members, borrowings |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin
3. Import each `.sql` file.

## Blog diagram
```mermaid
erDiagram
    users ||--o{ posts : writes
    users ||--o{ comments : writes
    categories ||--o{ posts : contains
    posts ||--o{ comments : has
    posts ||--o{ post_tags : has
    tags ||--o{ post_tags : labels
```

## Library diagram
```mermaid
erDiagram
    books ||--o{ book_authors : has
    authors ||--o{ book_authors : writes
    members ||--o{ borrowings : makes
    books ||--o{ borrowings : "appears in"
```

## What I built
- Two database designs with primary and foreign keys

## What I learned
- One-to-many and many-to-many relationships

## Problems and how I solved them
- Many-to-many relationships cannot be stored in one column, so I used junction tables (`post_tags`, `book_authors`).

## Demo video
[<YouTube>](https://youtu.be/Q9igtK6hK24)
