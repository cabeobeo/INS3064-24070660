# Week 01 – Homework 01: Personal Portfolio

## Task
Create a single personal portfolio page with PHP embedded in HTML, showing my personal information, education, technical skills and hobbies. The data must be stored in PHP variables, and a "Last updated" timestamp must be generated with `date()`.

## Files
| File | Purpose |
|---|---|
| `portfolio.php` | Portfolio page with PHP variables and a dynamic date |

## How to run
1. Start Apache in XAMPP (MySQL is not needed).
2. Open http://localhost/INS3064-24070660/week-01/homework/portfolio.php

## What I built
- A profile header with my name, student ID, short bio and a photo placeholder.
- Card-style sections for education, technical skills (with level dots) and hobbies.
- A custom navy, teal and yellow theme that adjusts to small screens.
- A dynamic "Last updated" timestamp in Vietnam time.

## What I learned
- How to embed PHP inside HTML and print values with `<?= ?>`.
- How to store data in variables and arrays, and display it with `foreach`.
- The difference between string concatenation and variable interpolation.
- How to use `date()` and `htmlspecialchars()`.

## Problems and how I solved them
- The timestamp depends on the server's time zone. I set it to `Asia/Ho_Chi_Minh`.
- Joining "first name + last name" gives the wrong order for a Vietnamese name. I used `$familyName` followed by `$givenName`.
- PHP code does not run when the file is opened directly. I open it through Apache on `localhost`.

## Demo video
[<YouTube>](https://youtu.be/0Xta7nwKciM)
