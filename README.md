# Student Management System (SQL)

A beginner-friendly SQL project that models a college: departments, instructors, students, courses and exam marks.
It contains **36 practical queries** that go from `SELECT` basics to joins, window functions, CTEs and views.

Works on **MySQL 8+** and **SQLite 3.44+** (tested on SQLite). On PostgreSQL, replace `CONCAT(a,' ',b)` with `a || ' ' || b` if you are on an old version.

## What you will practise

| Level | Topics | Queries |
|------|--------|---------|
| 1 | SELECT, WHERE, ORDER BY, LIKE, IN, BETWEEN, IS NULL | Q1-Q8 |
| 2 | COUNT, AVG, MAX, MIN, GROUP BY, HAVING | Q9-Q13 |
| 3 | INNER JOIN, LEFT JOIN, multi-table joins | Q14-Q18 |
| 4 | Real reports: report cards, toppers, grades, pass %, instructor workload | Q19-Q26 |
| 5 | Subqueries, window functions (`RANK`), CTEs, views | Q27-Q31 |
| 6 | INSERT, UPDATE, DELETE | Q32-Q36 |

## Database design

```
departments ──< instructors
     │               │
     │               └──< courses
     └──< students ──< enrollments >── courses
```

| Table | Purpose |
|-------|---------|
| `departments` | Branches such as Electrical, Computer Science |
| `instructors` | Faculty, each belongs to one department |
| `students` | Student details and department |
| `courses` | Courses with credits and the instructor teaching them |
| `enrollments` | Which student took which course, in which semester, and the marks (`NULL` = result not declared) |

`enrollments` is a **junction table**: it turns the many-to-many relationship between students and courses into two one-to-many links.

## How to run

**Option A: MySQL**
```bash
mysql -u root -p
```
```sql
CREATE DATABASE student_mgmt;
USE student_mgmt;
SOURCE 01_schema.sql;
SOURCE 02_sample_data.sql;
SOURCE 03_queries.sql;
```

**Option B: SQLite (no server needed)**
```bash
sqlite3 student.db < 01_schema.sql
sqlite3 student.db < 02_sample_data.sql
sqlite3 -header -column student.db < 03_queries.sql
```

**Option C: Online, no install.** Paste the files in order into [sqliteonline.com](https://sqliteonline.com) or [db-fiddle.com](https://www.db-fiddle.com).

## Example: how a query works

**Question:** Which students are in the top 3 by average marks?

```sql
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       ROUND(AVG(e.marks), 2) AS avg_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks IS NOT NULL
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY avg_marks DESC
LIMIT 3;
```

**Output**

| student_name | avg_marks |
|--------------|-----------|
| Ananya Roy   | 93.00 |
| Isha Sharma  | 90.00 |
| Priya Mondal | 85.00 |

**Step by step:** `JOIN` links each student to their marks, `WHERE` ignores pending results, `GROUP BY` makes one row per student, `AVG` computes the average, `ORDER BY ... DESC` puts the best first, and `LIMIT 3` keeps the top three.

## Ideas to extend the project

- Add an `attendance` table and find students below 75%.
- Add a `fees` table and list students with pending payments.
- Write a stored procedure that calculates a student's CGPA.
- Create a trigger that blocks marks outside 0-100 (or other business rules).
- Connect it to a Python/Flask or Java front end.

## Project structure

```
student-management-sql/
├── 01_schema.sql        # tables, keys, constraints, indexes
├── 02_sample_data.sql   # realistic sample data
├── 03_queries.sql       # 36 queries, easy to advanced
└── README.md
```

## License
MIT: free to use for learning.
