# Week 04 – Homework 04: University Course Registration Database

## Task
Design and create a MySQL database for a university course registration system, with constraints and sample data, in one SQL script.

## Files
| File | Purpose |
|---|---|
| `university_db.sql` | Creates `university_db`, its tables and the sample data |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin, choose **Import**, select `university_db.sql` and run it.

**Warning:** the script deletes any existing database named `university_db`.

## What I built
- Six tables: `departments`, `instructors`, `students`, `courses`, `semesters` and `enrollments`.
- Primary keys, foreign keys, unique, default and check constraints.
- Fictional sample data, including 14 enrollments.

## What I learned
- How to model one-to-many and many-to-many relationships.
- How to choose data types and constraints.
- How `ON DELETE` and `ON UPDATE` actions work.

## Problems and how I solved them
- Tables with foreign keys need their parent tables first, so I created them in dependency order.
- A student could register twice, so I added a composite unique key.
- Storing a letter grade next to the number would repeat information, so I store only the numeric grade.

## Demo video
[<YouTube>](https://youtu.be/T0u97fiA5Tg)
