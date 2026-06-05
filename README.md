# University Management System — MySQL

A complete SQL project built in MySQL covering everything from basic queries to stored procedures, triggers, and transactions. This was made as a learning project to practice core database concepts.

---

## What's Inside

The `UniversityDB.sql` file contains a fully working database script. Just run it in MySQL Workbench or any MySQL client and everything will set up on its own.

---

## Database Structure

**4 main tables:**

| Table | Description |
|---|---|
| `Students` | Student info — name, age, city |
| `Courses` | Course list with credit hours |
| `Teachers` | Teachers and their departments |
| `Enrollments` | Which student is in which course + their marks |

There's also an `Employees` table used specifically for the Self Join and NULL examples, and an `Accounts` table for the transaction demo.

## Topics Covered

### Basics
- CREATE DATABASE, CREATE TABLE
- INSERT, SELECT, UPDATE, DELETE
- WHERE conditions

### Aggregate Functions
- COUNT, AVG, MAX, MIN, SUM
- GROUP BY and HAVING

### Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- CROSS JOIN
- SELF JOIN

### Subqueries
- Simple subquery
- Nested subquery
- EXISTS / NOT EXISTS
- ANY / ALL

### Advanced
- Views
- Stored Procedures (with IN parameters)
- Triggers (AFTER INSERT, BEFORE DELETE)
- Transactions (COMMIT, ROLLBACK, SAVEPOINT)
- Indexes

### Extra Keywords
- DISTINCT, ALIAS, BETWEEN, IN, NOT IN
- LIKE with wildcards (`%`, `_`)
- IS NULL / IS NOT NULL
- LIMIT, ORDER BY (ASC/DESC)
- CASE (if-else in SQL)
- UNION / UNION ALL

### Constraints
- PRIMARY KEY, FOREIGN KEY
- CHECK, UNIQUE, DEFAULT
- AUTO_INCREMENT
- ON DELETE CASCADE / ON UPDATE CASCADE

### Functions
- String: UPPER, LOWER, LENGTH, CONCAT
- Date: CURDATE, CURTIME, NOW
- Math: ROUND, CEIL, FLOOR
- Window: ROW_NUMBER() OVER()

---

## How to Run

1. Open **MySQL Workbench** (or any MySQL client)
2. Open the file `UniversityDB.sql`
3. Run the whole script — it will create the database, tables, and insert sample data automatically
4. After that you can run individual queries from any section

> Make sure no database named `UniversityDB` already exists, otherwise drop it first:
> ```sql
> DROP DATABASE IF EXISTS UniversityDB;
> ```

---

## Sample Data

**Students:**
| ID | Name | Age | City |
|---|---|---|---|
| 1 | Ali | 20 | Lahore |
| 2 | Ahmed | 22 | Karachi |
| 3 | Sara | 21 | Islamabad |
| 4 | Ayesha | 23 | Faisalabad |
| 5 | Bilal | 24 | Multan |

**Enrollments (with Marks):**
| Student | Course | Marks |
|---|---|---|
| Ali | Database | 85 |
| Ali | OOP | 78 |
| Ahmed | Database | 90 |
| Sara | Operating System | 88 |
| Ayesha | AI | 92 |

---

## Tools Used

- MySQL 8.0
- MySQL Workbench

---

## Notes

- The `Employees` table used in Self Join is separate from the main university tables — it's just there to demonstrate the concept.
- `Employees2`, `Employees3`, `StudentsAI`, `EnrollmentsCascade` — these are extra tables made only to show CHECK, DEFAULT, AUTO_INCREMENT, and CASCADE constraints. They don't affect the main data.
- The SAVEPOINT example is inside a transaction block — run it step by step if you want to see how rollback to a checkpoint works.
