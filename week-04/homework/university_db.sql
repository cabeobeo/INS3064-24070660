-- =====================================================
-- Name       : Nguyễn Thị Thanh Hà
-- Student ID : 24070660
-- Assignment : Week 04 - University Course Registration Database
-- =====================================================

SET NAMES utf8mb4; -- keep Vietnamese characters correct

-- Start from scratch so the script can be run again
DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE university_db;

-- Drop child tables before parent tables
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS departments;

-- departments: academic departments
CREATE TABLE departments (
    id          INT AUTO_INCREMENT PRIMARY KEY,               -- PK: identifies each department
    name        VARCHAR(100) NOT NULL UNIQUE,                 -- required, no duplicate names
    code        VARCHAR(10)  NOT NULL UNIQUE,                 -- required short code, unique
    description TEXT,                                         -- optional details
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP   -- filled in automatically
) ENGINE=InnoDB;

-- semesters: teaching periods
CREATE TABLE semesters (
    id         INT AUTO_INCREMENT PRIMARY KEY,                -- PK
    name       VARCHAR(30) NOT NULL UNIQUE,                   -- one row per semester
    start_date DATE NOT NULL,                                 -- required
    end_date   DATE NOT NULL,                                 -- required
    CONSTRAINT chk_semester_dates CHECK (end_date > start_date) -- must end after it starts
) ENGINE=InnoDB;

-- instructors: teaching staff, each in one department (1:N)
CREATE TABLE instructors (
    id            INT AUTO_INCREMENT PRIMARY KEY,             -- PK
    department_id INT NOT NULL,                               -- required department
    full_name     VARCHAR(100) NOT NULL,                      -- required
    email         VARCHAR(100) NOT NULL UNIQUE,               -- one account per email
    hire_date     DATE NOT NULL,                              -- required
    -- FK: a department with instructors cannot be deleted; ID changes are copied
    CONSTRAINT fk_instructor_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- students: student records, each with one major (1:N)
CREATE TABLE students (
    id            INT AUTO_INCREMENT PRIMARY KEY,             -- PK
    department_id INT NOT NULL,                               -- major is required
    student_code  VARCHAR(20)  NOT NULL UNIQUE,               -- official student ID, unique
    full_name     VARCHAR(100) NOT NULL,                      -- required
    email         VARCHAR(100) NOT NULL UNIQUE,               -- unique email
    gender        ENUM('Male','Female','Other') NOT NULL,     -- fixed set of values
    date_of_birth DATE NOT NULL,                              -- required
    -- FK: a department with students cannot be deleted; ID changes are copied
    CONSTRAINT fk_student_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- courses: courses offered by a department and taught by an instructor
CREATE TABLE courses (
    id            INT AUTO_INCREMENT PRIMARY KEY,             -- PK
    department_id INT NOT NULL,                               -- owning department
    instructor_id INT NULL,                                   -- empty if not yet assigned
    course_code   VARCHAR(20)  NOT NULL UNIQUE,               -- unique course code
    title         VARCHAR(150) NOT NULL,                      -- required
    description   TEXT,                                       -- optional
    credits       INT NOT NULL DEFAULT 3,                     -- most courses have 3 credits
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6), -- sensible range
    -- FK: a department with courses cannot be deleted
    CONSTRAINT fk_course_department FOREIGN KEY (department_id)
        REFERENCES departments(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    -- FK: if an instructor leaves, keep the course without an instructor
    CONSTRAINT fk_course_instructor FOREIGN KEY (instructor_id)
        REFERENCES instructors(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- enrollments: junction table (M:N between students and courses, per semester)
CREATE TABLE enrollments (
    id          INT AUTO_INCREMENT PRIMARY KEY,               -- PK
    student_id  INT NOT NULL,
    course_id   INT NOT NULL,
    semester_id INT NOT NULL,
    grade       DECIMAL(3,2) DEFAULT NULL,                    -- NULL means not graded yet
    enrolled_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,  -- time of registration
    CONSTRAINT chk_grade CHECK (grade BETWEEN 0.00 AND 4.00), -- 4-point scale
    -- no duplicate registration in the same semester
    UNIQUE KEY unique_enrollment (student_id, course_id, semester_id),
    -- FK: deleting a student removes their registrations
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES students(id) ON DELETE CASCADE ON UPDATE CASCADE,
    -- FK: a course with registrations cannot be deleted
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES courses(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    -- FK: a semester with registrations cannot be deleted
    CONSTRAINT fk_enrollment_semester FOREIGN KEY (semester_id)
        REFERENCES semesters(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ================= Sample data (fictional) =================
INSERT INTO departments (id, name, code, description) VALUES
(1, 'Management Information Systems', 'MIS', 'Information systems for organisations'),
(2, 'Computer Science', 'CS', 'Software, algorithms and data'),
(3, 'Business Administration', 'BA', 'Management and business operations'),
(4, 'Accounting and Finance', 'AF', 'Accounting, auditing and finance'),
(5, 'Marketing', 'MKT', 'Consumer behaviour and digital marketing');

INSERT INTO semesters (id, name, start_date, end_date) VALUES
(1, 'Fall 2024',   '2024-09-02', '2025-01-10'),
(2, 'Spring 2025', '2025-02-10', '2025-06-13'),
(3, 'Fall 2025',   '2025-09-01', '2026-01-09'),
(4, 'Spring 2026', '2026-02-09', '2026-06-12'),
(5, 'Fall 2026',   '2026-09-07', '2027-01-15');

INSERT INTO instructors (id, department_id, full_name, email, hire_date) VALUES
(1, 1, 'Trần Minh Đức',  'duc.tran@example.edu.vn',  '2018-08-15'),
(2, 2, 'Lê Thu Hương',   'huong.le@example.edu.vn',  '2020-01-06'),
(3, 3, 'Phạm Quốc Bảo',  'bao.pham@example.edu.vn',  '2016-09-01'),
(4, 4, 'Vũ Thị Lan',     'lan.vu@example.edu.vn',    '2019-03-11'),
(5, 5, 'Đỗ Hoàng Nam',   'nam.do@example.edu.vn',    '2021-10-04');

INSERT INTO students (id, department_id, student_code, full_name, email, gender, date_of_birth) VALUES
(1, 1, 'SV240001', 'Nguyễn Văn An',  'an.nguyen@example.edu.vn',  'Male',   '2006-03-12'),
(2, 1, 'SV240002', 'Trần Thị Bích',  'bich.tran@example.edu.vn',  'Female', '2006-07-25'),
(3, 2, 'SV240003', 'Lê Hoàng Cường', 'cuong.le@example.edu.vn',   'Male',   '2005-11-02'),
(4, 3, 'SV240004', 'Phạm Thu Dung',  'dung.pham@example.edu.vn',  'Female', '2006-01-19'),
(5, 4, 'SV240005', 'Hoàng Gia Huy',  'huy.hoang@example.edu.vn',  'Male',   '2006-09-30'),
(6, 5, 'SV250006', 'Vũ Ngọc Linh',   'linh.vu@example.edu.vn',    'Female', '2007-05-08'),
(7, 2, 'SV250007', 'Đặng Minh Khôi', 'khoi.dang@example.edu.vn',  'Male',   '2007-12-14');

INSERT INTO courses (id, department_id, instructor_id, course_code, title, description, credits) VALUES
(1, 1, 1, 'INS3064', 'Web Application Development', 'PHP and MySQL', 3),
(2, 1, 1, 'INS2055', 'Database Management Systems', 'Relational design and SQL', 3),
(3, 2, 2, 'CS1010',  'Introduction to Programming', 'Programming basics', 4),
(4, 3, 3, 'BA2001',  'Principles of Management', 'Planning and leadership', 3),
(5, 4, 4, 'AF1001',  'Financial Accounting', 'Financial statements', 3),
(6, 5, 5, 'MKT2002', 'Digital Marketing', 'Online channels and analytics', 2);

INSERT INTO enrollments (student_id, course_id, semester_id, grade) VALUES
(1, 3, 1, 3.50),
(2, 3, 1, 3.80),
(3, 3, 1, 4.00),
(4, 4, 2, 3.00),
(5, 5, 2, 2.50),
(1, 2, 3, 3.70),
(2, 2, 3, 3.20),
(6, 6, 3, 3.60),
(7, 3, 4, 1.80),
(3, 2, 4, 3.90),
(1, 1, 5, NULL),
(2, 1, 5, NULL),
(4, 6, 5, NULL),
(6, 4, 5, NULL);
