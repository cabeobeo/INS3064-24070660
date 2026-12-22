# Week 02 – Homework 02: Student Grade Calculator

## Task
Build a PHP page that calculates each student's average, highest score, lowest score and letter grade, then shows the results in an HTML table sorted by average.

## Files
| File | Purpose |
|---|---|
| `grade_calculator.php` | Student data, calculation functions and the HTML results table |

## How to run
1. Start Apache in XAMPP (MySQL is not needed).
2. Open http://localhost/INS3064-24070660/week-02/homework/grade_calculator.php

## What I built
- A table of seven students ranked by average score.
- Two custom functions: `calculateAverage()` and `assignGrade()`.
- Color-coded letter grades from A to F.
- Test data for perfect scores, identical scores, a zero and an average of exactly 90.

## What I learned
- How to combine associative and indexed arrays.
- How to use `for`, `foreach` and `if/elseif/else`.
- How to sort results with `usort()`.

## Problems and how I solved them
- An empty score list would cause division by zero, so the function returns 0 in that case.
- The results needed to be ordered by average, so I used `usort()` with a comparison function.
- A whole-number average such as 90 should show one decimal place, so I used `number_format()`.

## Demo video
[<YouTube>](https://youtu.be/3xiHzHPoRPA)
