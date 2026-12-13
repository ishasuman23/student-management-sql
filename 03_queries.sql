-- ============================================================
-- Student Management System - Practical Queries
-- File 3 of 3: run after 01_schema.sql and 02_sample_data.sql
-- Organised from easy to advanced. Each query has a comment
-- explaining what it does.
-- ============================================================


-- ############################################################
-- LEVEL 1: BASICS (SELECT, WHERE, ORDER BY, LIMIT)
-- ############################################################

-- Q1. View all students
SELECT * FROM students;

-- Q2. Only names and cities, sorted by first name
SELECT first_name, last_name, city
FROM students
ORDER BY first_name;

-- Q3. Students from Kolkata
SELECT first_name, last_name, city
FROM students
WHERE city = 'Kolkata';

-- Q4. Female students admitted in 2024 or later
SELECT first_name, last_name, admission_year
FROM students
WHERE gender = 'F' AND admission_year >= 2024;

-- Q5. Students whose first name starts with 'A'
SELECT first_name, last_name
FROM students
WHERE first_name LIKE 'A%';

-- Q6. Students from Kolkata, Howrah or Durgapur
SELECT first_name, city
FROM students
WHERE city IN ('Kolkata', 'Howrah', 'Durgapur');

-- Q7. Students born between 2004-01-01 and 2004-12-31
SELECT first_name, last_name, date_of_birth
FROM students
WHERE date_of_birth BETWEEN '2004-01-01' AND '2004-12-31';

-- Q8. Enrollments where the result is not declared yet
SELECT * FROM enrollments
WHERE marks IS NULL;


-- ############################################################
-- LEVEL 2: AGGREGATES (COUNT, AVG, MAX, MIN, GROUP BY, HAVING)
-- ############################################################

-- Q9. Total number of students
SELECT COUNT(*) AS total_students FROM students;

-- Q10. Students per city
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
ORDER BY student_count DESC;

-- Q11. Students per admission year
SELECT admission_year, COUNT(*) AS student_count
FROM students
GROUP BY admission_year
ORDER BY admission_year;

-- Q12. Highest, lowest and average marks across all enrollments
SELECT MAX(marks) AS highest,
       MIN(marks) AS lowest,
       ROUND(AVG(marks), 2) AS average
FROM enrollments;

-- Q13. Cities that have more than 2 students (HAVING filters groups)
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
HAVING COUNT(*) > 2;


-- ############################################################
-- LEVEL 3: JOINS (combining tables)
-- ############################################################

-- Q14. Each student with their department name (INNER JOIN)
SELECT s.student_id,
       s.first_name,
       s.last_name,
       d.department_name
FROM students s
JOIN departments d ON s.department_id = d.department_id
ORDER BY d.department_name, s.first_name;

-- Q15. Which courses is each student enrolled in, and their marks?
SELECT s.first_name,
       c.course_name,
       e.semester,
       e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
ORDER BY s.first_name, c.course_name;

-- Q16. Course list with instructor names
SELECT c.course_name, c.credits, i.full_name AS instructor
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id;

-- Q17. Students NOT enrolled in any course (LEFT JOIN + IS NULL)
SELECT s.student_id, s.first_name, s.last_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Q18. Courses that nobody has enrolled in
SELECT c.course_id, c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;


-- ############################################################
-- LEVEL 4: PRACTICAL REPORTS (what a real college would ask)
-- ############################################################

-- Q19. Number of students in each department
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_name
ORDER BY total_students DESC;

-- Q20. Average marks per course
SELECT c.course_name,
       COUNT(e.enrollment_id) AS students_enrolled,
       ROUND(AVG(e.marks), 2) AS avg_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY avg_marks DESC;

-- Q21. Student report card: average marks and total courses
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       COUNT(e.course_id)       AS courses_taken,
       ROUND(AVG(e.marks), 2)   AS avg_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks IS NOT NULL
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY avg_marks DESC;

-- Q22. Top 3 students by average marks
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       ROUND(AVG(e.marks), 2) AS avg_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks IS NOT NULL
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY avg_marks DESC
LIMIT 3;

-- Q23. Grade for every result (CASE expression)
SELECT s.first_name,
       c.course_name,
       e.marks,
       CASE
           WHEN e.marks >= 90 THEN 'A+'
           WHEN e.marks >= 80 THEN 'A'
           WHEN e.marks >= 70 THEN 'B'
           WHEN e.marks >= 60 THEN 'C'
           WHEN e.marks >= 40 THEN 'D'
           ELSE 'F (Fail)'
       END AS grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
WHERE e.marks IS NOT NULL
ORDER BY e.marks DESC;

-- Q24. Students who failed at least one course (marks < 40)
SELECT DISTINCT s.first_name, s.last_name, c.course_name, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses  c ON e.course_id  = c.course_id
WHERE e.marks < 40;

-- Q25. Instructor workload: courses taught and students taught
SELECT i.full_name,
       COUNT(DISTINCT c.course_id)  AS courses_taught,
       COUNT(e.enrollment_id)       AS total_enrollments
FROM instructors i
LEFT JOIN courses c      ON i.instructor_id = c.instructor_id
LEFT JOIN enrollments e  ON c.course_id     = e.course_id
GROUP BY i.instructor_id, i.full_name
ORDER BY total_enrollments DESC;

-- Q26. Pass percentage per course (pass mark = 40)
SELECT c.course_name,
       COUNT(*) AS appeared,
       SUM(CASE WHEN e.marks >= 40 THEN 1 ELSE 0 END) AS passed,
       ROUND(100.0 * SUM(CASE WHEN e.marks >= 40 THEN 1 ELSE 0 END) / COUNT(*), 1) AS pass_percent
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
WHERE e.marks IS NOT NULL
GROUP BY c.course_name;


-- ############################################################
-- LEVEL 5: ADVANCED (subqueries, CTEs, window functions, views)
-- ############################################################

-- Q27. Students scoring above the overall average (subquery)
SELECT s.first_name, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- Q28. Topper of each course (window function RANK)
SELECT course_name, first_name, marks
FROM (
    SELECT c.course_name,
           s.first_name,
           e.marks,
           RANK() OVER (PARTITION BY c.course_id ORDER BY e.marks DESC) AS rnk
    FROM enrollments e
    JOIN students s ON e.student_id = s.student_id
    JOIN courses  c ON e.course_id  = c.course_id
    WHERE e.marks IS NOT NULL
) ranked
WHERE rnk = 1;

-- Q29. Rank students inside each department by average marks (CTE)
WITH student_avg AS (
    SELECT s.student_id,
           s.first_name,
           s.department_id,
           AVG(e.marks) AS avg_marks
    FROM students s
    JOIN enrollments e ON s.student_id = e.student_id
    WHERE e.marks IS NOT NULL
    GROUP BY s.student_id, s.first_name, s.department_id
)
SELECT d.department_name,
       sa.first_name,
       ROUND(sa.avg_marks, 2) AS avg_marks,
       RANK() OVER (PARTITION BY sa.department_id ORDER BY sa.avg_marks DESC) AS dept_rank
FROM student_avg sa
JOIN departments d ON sa.department_id = d.department_id;

-- Q30. Students who scored above their department's average (correlated subquery)
SELECT s.first_name, AVG(e.marks) AS student_avg
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks IS NOT NULL
GROUP BY s.student_id, s.first_name, s.department_id
HAVING AVG(e.marks) > (
    SELECT AVG(e2.marks)
    FROM enrollments e2
    JOIN students s2 ON e2.student_id = s2.student_id
    WHERE s2.department_id = s.department_id
      AND e2.marks IS NOT NULL
);

-- Q31. A reusable VIEW: student result sheet
DROP VIEW IF EXISTS vw_student_results;
CREATE VIEW vw_student_results AS
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       d.department_name,
       c.course_name,
       e.semester,
       e.marks
FROM enrollments e
JOIN students    s ON e.student_id    = s.student_id
JOIN courses     c ON e.course_id     = c.course_id
JOIN departments d ON s.department_id = d.department_id;

-- Use the view like a normal table:
SELECT * FROM vw_student_results WHERE department_name = 'Electrical Engineering';


-- ############################################################
-- LEVEL 6: DATA MODIFICATION (INSERT, UPDATE, DELETE)
-- ############################################################

-- Q32. Admit a new student
INSERT INTO students
VALUES (14, 'Tanvi', 'Saha', 'tanvi.saha@college.edu', 'F', '2005-08-09', 2, 2025, 'Kolkata');

-- Q33. Enroll her in a course
INSERT INTO enrollments VALUES (23, 14, 203, 'Sem 1', NULL);

-- Q34. Declare her result (UPDATE)
UPDATE enrollments
SET marks = 84
WHERE student_id = 14 AND course_id = 203;

-- Q35. Student moved to a new city
UPDATE students
SET city = 'Howrah'
WHERE student_id = 14;

-- Q36. Remove the enrollment, then the student (child rows first!)
DELETE FROM enrollments WHERE student_id = 14;
DELETE FROM students    WHERE student_id = 14;
