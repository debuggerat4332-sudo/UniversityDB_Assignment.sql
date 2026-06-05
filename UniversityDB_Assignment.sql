CREATE DATABASE UniversityDB;
USE UniversityDB;


-- Create Tables

CREATE TABLE Students
(
    StudentID   INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Age         INT,
    City        VARCHAR(50)
);

CREATE TABLE Courses
(
    CourseID    INT PRIMARY KEY,
    CourseName  VARCHAR(50),
    CreditHours INT
);

CREATE TABLE Teachers
(
    TeacherID   INT PRIMARY KEY,
    TeacherName VARCHAR(50),
    Department  VARCHAR(50)
);

CREATE TABLE Enrollments
(
    EnrollmentID INT PRIMARY KEY,
    StudentID    INT,
    CourseID     INT,
    Marks        INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
);


-- Insert Data

INSERT INTO Students VALUES
(1, 'Ali',    20, 'Lahore'),
(2, 'Ahmed',  22, 'Karachi'),
(3, 'Sara',   21, 'Islamabad'),
(4, 'Ayesha', 23, 'Faisalabad'),
(5, 'Bilal',  24, 'Multan');

INSERT INTO Courses VALUES
(101, 'Database',         3),
(102, 'OOP',              3),
(103, 'Operating System', 4),
(104, 'AI',               3);

INSERT INTO Teachers VALUES
(1, 'Usman', 'CS'),
(2, 'Kashif', 'CS'),
(3, 'Asad',  'IT');

INSERT INTO Enrollments VALUES
(1, 1, 101, 85),
(2, 1, 102, 78),
(3, 2, 101, 90),
(4, 3, 103, 88),
(5, 4, 104, 92);


-- Select All Students

SELECT * FROM Students;

-- Students from Lahore

SELECT * FROM Students WHERE City = 'Lahore';

-- Students Age Greater Than 21

SELECT * FROM Students WHERE Age > 21;


-- Update

UPDATE Students SET City = 'Rawalpindi' WHERE StudentID = 3;


-- Delete

DELETE FROM Students WHERE StudentID = 5;


-- Total Students

SELECT COUNT(*) AS TotalStudents FROM Students;

-- Average Age

SELECT AVG(Age) FROM Students;

-- Maximum Marks

SELECT MAX(Marks) FROM Enrollments;

-- Minimum Marks

SELECT MIN(Marks) FROM Enrollments;

-- Total Marks

SELECT SUM(Marks) FROM Enrollments;


-- Students Per City

SELECT City, COUNT(*) AS TotalStudents
FROM Students
GROUP BY City;

-- Cities Having More Than 1 Student

SELECT City, COUNT(*) AS TotalStudents
FROM Students
GROUP BY City
HAVING COUNT(*) > 1;


-- Inner Join

SELECT s.StudentName, c.CourseName, e.Marks
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON c.CourseID  = e.CourseID;

-- Left Join

SELECT s.StudentName, e.Marks
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID;

-- Right Join

SELECT s.StudentName, e.Marks
FROM Students s
RIGHT JOIN Enrollments e ON s.StudentID = e.StudentID;

-- Cross Join

SELECT StudentName, CourseName
FROM Students
CROSS JOIN Courses;

-- Self Join

CREATE TABLE Employees
(
    EmployeeID   INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID    INT
);

INSERT INTO Employees VALUES
(1, 'CEO',       NULL),
(2, 'Manager',   1),
(3, 'Developer', 2);

SELECT E.EmployeeName, M.EmployeeName AS Manager
FROM Employees E
LEFT JOIN Employees M ON E.ManagerID = M.EmployeeID;


-- Students Above Average Age

SELECT * FROM Students
WHERE Age > (SELECT AVG(Age) FROM Students);

-- Highest Marks Holder

SELECT * FROM Enrollments
WHERE Marks = (SELECT MAX(Marks) FROM Enrollments);


-- Union

SELECT StudentName AS Name FROM Students
UNION
SELECT TeacherName FROM Teachers;


-- View

CREATE VIEW StudentCourseView AS
SELECT s.StudentName, c.CourseName, e.Marks
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON c.CourseID  = e.CourseID;

SELECT * FROM StudentCourseView;


-- Stored Procedure - Get Student

DELIMITER //
CREATE PROCEDURE GetStudent(IN SID INT)
BEGIN
    SELECT * FROM Students WHERE StudentID = SID;
END //
DELIMITER ;

CALL GetStudent(1);

-- Stored Procedure - Add Student

DELIMITER //
CREATE PROCEDURE AddStudent(
    IN SID   INT,
    IN SNAME VARCHAR(50),
    IN SAGE  INT,
    IN SCITY VARCHAR(50)
)
BEGIN
    INSERT INTO Students VALUES(SID, SNAME, SAGE, SCITY);
END //
DELIMITER ;

CALL AddStudent(6, 'Hamza', 22, 'Lahore');


-- Audit Table

CREATE TABLE Audit
(
    Message VARCHAR(200)
);

-- After Insert Trigger

DELIMITER //
CREATE TRIGGER StudentInsertLog
AFTER INSERT ON Students
FOR EACH ROW
BEGIN
    INSERT INTO Audit VALUES(CONCAT('Student Added: ', NEW.StudentName));
END //
DELIMITER ;

INSERT INTO Students VALUES(7, 'Hassan', 21, 'Sialkot');

SELECT * FROM Audit;

-- Before Delete Trigger

DELIMITER //
CREATE TRIGGER BeforeStudentDelete
BEFORE DELETE ON Students
FOR EACH ROW
BEGIN
    INSERT INTO Audit VALUES(CONCAT('Deleted Student: ', OLD.StudentName));
END //
DELIMITER ;


-- Transactions

CREATE TABLE Accounts
(
    AccountID INT PRIMARY KEY,
    Balance   DECIMAL(10, 2)
);

INSERT INTO Accounts VALUES
(1, 5000),
(2, 3000);

START TRANSACTION;
UPDATE Accounts SET Balance = Balance - 1000 WHERE AccountID = 1;
UPDATE Accounts SET Balance = Balance + 1000 WHERE AccountID = 2;
COMMIT;

-- Rollback Example

START TRANSACTION;
UPDATE Accounts SET Balance = Balance - 500;
ROLLBACK;


-- Index

CREATE INDEX idx_studentname ON Students(StudentName);


-- Top Student of Each Course

SELECT CourseID, MAX(Marks) AS HighestMarks
FROM Enrollments
GROUP BY CourseID;


-- Distinct

SELECT DISTINCT City FROM Students;

-- Alias

SELECT StudentName AS Name FROM Students;

-- Between

SELECT * FROM Students WHERE Age BETWEEN 20 AND 23;

-- IN

SELECT * FROM Students WHERE City IN ('Lahore', 'Karachi');

-- NOT IN

SELECT * FROM Students WHERE City NOT IN ('Lahore', 'Karachi');

-- LIKE

SELECT * FROM Students WHERE StudentName LIKE 'A%';
SELECT * FROM Students WHERE StudentName LIKE '%a';
SELECT * FROM Students WHERE StudentName LIKE '%li%';

-- IS NULL

SELECT * FROM Employees WHERE ManagerID IS NULL;

-- IS NOT NULL

SELECT * FROM Employees WHERE ManagerID IS NOT NULL;

-- LIMIT

SELECT * FROM Students LIMIT 3;

-- ORDER BY ASC

SELECT * FROM Students ORDER BY Age ASC;

-- ORDER BY DESC

SELECT * FROM Students ORDER BY Age DESC;

-- CASE

SELECT StudentName,
    CASE
        WHEN Marks >= 90 THEN 'A'
        WHEN Marks >= 80 THEN 'B'
        ELSE 'C'
    END AS Grade
FROM Enrollments;

-- EXISTS

SELECT * FROM Students s
WHERE EXISTS (
    SELECT * FROM Enrollments e WHERE s.StudentID = e.StudentID
);

-- NOT EXISTS

SELECT * FROM Students s
WHERE NOT EXISTS (
    SELECT * FROM Enrollments e WHERE s.StudentID = e.StudentID
);

-- ANY

SELECT * FROM Enrollments
WHERE Marks > ANY (
    SELECT Marks FROM Enrollments WHERE CourseID = 101
);

-- ALL

SELECT * FROM Enrollments
WHERE Marks > ALL (
    SELECT Marks FROM Enrollments WHERE CourseID = 101
);

-- Nested Subquery

SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    WHERE Marks = (SELECT MAX(Marks) FROM Enrollments)
);

-- UNION ALL

SELECT StudentName FROM Students
UNION ALL
SELECT TeacherName FROM Teachers;

-- HAVING with Aggregate

SELECT CourseID, AVG(Marks)
FROM Enrollments
GROUP BY CourseID
HAVING AVG(Marks) > 80;

-- CHECK Constraint

CREATE TABLE Employees2
(
    EmployeeID INT PRIMARY KEY,
    Age        INT CHECK(Age >= 18)
);

-- UNIQUE Constraint

CREATE TABLE Users
(
    UserID INT PRIMARY KEY,
    Email  VARCHAR(100) UNIQUE
);

-- DEFAULT Constraint

CREATE TABLE Employees3
(
    ID   INT PRIMARY KEY,
    City VARCHAR(50) DEFAULT 'Lahore'
);

-- AUTO_INCREMENT

CREATE TABLE StudentsAI
(
    StudentID   INT AUTO_INCREMENT PRIMARY KEY,
    StudentName VARCHAR(50)
);

-- ON DELETE CASCADE

CREATE TABLE EnrollmentsCascade
(
    EnrollmentID INT PRIMARY KEY,
    StudentID    INT,
    FOREIGN KEY(StudentID) REFERENCES Students(StudentID) ON DELETE CASCADE
);

-- CREATE INDEX

CREATE INDEX idx_city ON Students(City);

-- DROP INDEX

DROP INDEX idx_city ON Students;

-- SAVEPOINT

START TRANSACTION;
UPDATE Accounts SET Balance = Balance - 1000 WHERE AccountID = 1;
SAVEPOINT Point1;
UPDATE Accounts SET Balance = Balance + 1000 WHERE AccountID = 2;
ROLLBACK TO Point1;
COMMIT;


-- String Functions

SELECT UPPER(StudentName) FROM Students;
SELECT LOWER(StudentName) FROM Students;
SELECT LENGTH(StudentName) FROM Students;
SELECT CONCAT(StudentName, ' - ', City) FROM Students;


-- Date Functions

SELECT CURDATE();
SELECT CURTIME();
SELECT NOW();


-- Math Functions

SELECT ROUND(45.678, 2);
SELECT CEIL(12.1);
SELECT FLOOR(12.9);


-- ROW NUMBER

SELECT StudentID, ROW_NUMBER() OVER() AS RowNum
FROM Students;