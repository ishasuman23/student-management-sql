-- ============================================================
-- Student Management System - Schema
-- File 1 of 3: run this first
-- Works on MySQL 8+ (also runs on SQLite / PostgreSQL with small tweaks)
-- ============================================================

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

-- 1. Departments -------------------------------------------------
CREATE TABLE departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE
);

-- 2. Instructors -------------------------------------------------
CREATE TABLE instructors (
    instructor_id   INT PRIMARY KEY,
    full_name       VARCHAR(80) NOT NULL,
    email           VARCHAR(100) UNIQUE,
    department_id   INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 3. Students ----------------------------------------------------
CREATE TABLE students (
    student_id      INT PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(100) UNIQUE NOT NULL,
    gender          CHAR(1) CHECK (gender IN ('M', 'F', 'O')),
    date_of_birth   DATE,
    department_id   INT NOT NULL,
    admission_year  INT NOT NULL,
    city            VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 4. Courses -----------------------------------------------------
CREATE TABLE courses (
    course_id       INT PRIMARY KEY,
    course_name     VARCHAR(100) NOT NULL,
    credits         INT NOT NULL CHECK (credits > 0),
    department_id   INT NOT NULL,
    instructor_id   INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 5. Enrollments (links students <-> courses, stores marks) -------
-- marks is NULL while the result has not been declared yet.
CREATE TABLE enrollments (
    enrollment_id   INT PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    semester        VARCHAR(20) NOT NULL,
    marks           INT CHECK (marks BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id),
    UNIQUE (student_id, course_id, semester)   -- no duplicate enrollment
);

-- Indexes to speed up the most common joins
CREATE INDEX idx_students_dept   ON students(department_id);
CREATE INDEX idx_enroll_student  ON enrollments(student_id);
CREATE INDEX idx_enroll_course   ON enrollments(course_id);
