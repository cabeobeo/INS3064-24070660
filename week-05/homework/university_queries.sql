-- =====================================================
-- Name       : Nguyễn Thị Thanh Hà
-- Student ID : 24070660
-- Assignment : Week 05 - University Database Queries
-- =====================================================

USE university_db;
SET NAMES utf8mb4;

/*
 * Query 1: All Students
 * Description: Retrieves every column of the students table to review all student records.
 * Expected Output: All 7 students with all 7 columns.
 */
SELECT *
FROM students
ORDER BY id;


/*
 * Query 2: Grades Above 3.0
 * Description: Uses a comparison operator to find enrollments with a grade higher than 3.00.
 *              Ungraded (NULL) enrollments are not included.
 * Expected Output: Enrollments with grades from 3.20 to 4.00.
 */
SELECT id, student_id, course_id, grade
FROM enrollments
WHERE grade > 3.00
ORDER BY id;

/*
 * Query 3: MIS Courses With At Least 3 Credits
 * Description: Combines two conditions with AND: the course belongs to department 1 (MIS)
 *              and has 3 or more credits.
 * Expected Output: The two MIS courses.
 */
SELECT course_code, title, credits
FROM courses
WHERE department_id = 1 AND credits >= 3
ORDER BY course_code;


/*
 * Query 4: Students Ordered by Given Name
 * Description: Sorts students by the last word of their name (the Vietnamese given name),
 *              then by full name.
 * Expected Output: All 7 students in ascending order of given name.
 */
SELECT student_code, full_name, SUBSTRING_INDEX(full_name, ' ', -1) AS given_name
FROM students
ORDER BY given_name ASC, full_name ASC;

/*
 * Query 5: Top 3 Grades
 * Description: Sorts grades from high to low and returns only the first three rows.
 * Expected Output: The three highest-graded enrollments.
 */
SELECT id, student_id, course_id, grade
FROM enrollments
WHERE grade IS NOT NULL
ORDER BY grade DESC, id ASC
LIMIT 3;


/*
 * Query 6: Introduction Courses
 * Description: Uses LIKE to find courses whose title contains the word Introduction.
 * Expected Output: One course: CS1010.
 */
SELECT course_code, title
FROM courses
WHERE title LIKE '%Introduction%';


/*
 * Query 7: Students per Department
 * Description: Counts the students in each department. LEFT JOIN keeps departments
 *              even if they have no students.
 * Expected Output: One row for each of the 5 departments.
 */
SELECT d.name AS department_name, COUNT(s.id) AS total_students
FROM departments d
LEFT JOIN students s ON s.department_id = d.id
GROUP BY d.id, d.name
ORDER BY total_students DESC, d.name;

/*
 * Query 8: Students With More Than 2 Enrollments
 * Description: Groups enrollments by student and uses HAVING to keep only students
 *              with more than two enrollments.
 * Expected Output: Two students, each with 3 enrollments.
 */
SELECT s.student_code, s.full_name, COUNT(e.id) AS total_enrollments
FROM students s
JOIN enrollments e ON e.student_id = s.id
GROUP BY s.id, s.student_code, s.full_name
HAVING COUNT(e.id) > 2
ORDER BY s.student_code;


/*
 * Query 9: Courses with Instructor Names
 * Description: Joins courses and instructors through instructor_id to show who teaches
 *              each course. Courses without an instructor are not listed.
 * Expected Output: All 6 courses with their instructors.
 */
SELECT c.course_code, c.title AS course_title, i.full_name AS instructor_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.id
ORDER BY c.course_code;


/*
 * Query 10: Full Enrollment List
 * Description: Joins enrollments, students, courses and semesters to show readable
 *              registration details. A NULL grade means not graded yet.
 * Expected Output: All 14 enrollments in semester order.
 */
SELECT s.full_name AS student_name, c.title AS course_title,
       sm.name AS semester_name, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
JOIN semesters sm ON e.semester_id = sm.id
ORDER BY sm.start_date, s.student_code, c.course_code;

