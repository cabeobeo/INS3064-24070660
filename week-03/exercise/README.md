# Week 03 – Exercises: PHP Forms

## Task
Build three forms processed by PHP: a validated contact form, a calculator with a dropdown, and a login form that counts failed attempts.

## Files
| File | Purpose |
|---|---|
| `contact.php` | Contact form with validation and success/error messages |
| `calculator.php` | Calculator for two numbers |
| `login.php` | Login check with a failed-attempt counter |
| `style.css` | Shared styling |

## How to run
1. Start Apache in XAMPP.
2. Open http://localhost/INS3064-24070660/week-03/exercise/contact.php (then `calculator.php` and `login.php`).

Test account: `admin` / `123456`

## What I built
- Forms sent with the POST method
- Server-side validation and safe output with `htmlspecialchars`
- A failed-login counter stored in a session

## What I learned
- How to read form data with `$_POST`
- How sessions keep data between page loads

## Problems and how I solved them
- Normal variables reset on every request, so the counter uses `$_SESSION`.
- Dividing by zero causes an error, so it is checked first.

## Demo video
[<YouTube>](https://youtu.be/Js4nnjLWyZo)
