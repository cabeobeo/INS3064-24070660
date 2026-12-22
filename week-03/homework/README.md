# Week 03 – Homework 03: Registration and Survey Application

## Task
Build a three-page PHP application with a registration form, a survey form and a summary page, using server-side validation and sessions.

## Files
| File | Purpose |
|---|---|
| `register.php` | Registration form with validation and error messages |
| `survey.php` | Survey about language, experience and interests |
| `summary.php` | Shows the collected data and the Start Over button |
| `style.css` | Shared style for all pages |

## How to run
1. Start Apache in XAMPP (MySQL is not needed).
2. Open http://localhost/INS3064-24070660/week-03/homework/register.php

## What I built
- Server-side validation with inline errors and preserved values.
- Session-protected survey and summary pages.
- A summary page with a thank-you message and Start Over.

## What I learned
- How to receive form data with `$_POST`.
- How to keep data between pages with sessions.
- How to redirect with `header()` and escape output with `htmlspecialchars()`.

## Problems and how I solved them
- `header()` fails after output has started, so all PHP logic is at the top of each file.
- Passwords should not be kept as plain text, so I store a hash and never display it.
- Users could open pages directly, so each protected page checks the session first.

## Demo video
[<YouTube>](https://youtu.be/hlVWYhidwaA)
