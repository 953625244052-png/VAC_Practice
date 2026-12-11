CREATE DATABASE
CREATE DATABASE CollegeDB;

-- USE DATABASE
USE CollegeDB;

-- CREATE DEPARTMENT TABLE
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30)
);

-- CREATE STUDENT TABLE
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(30),
    Dept_ID INT,
    City VARCHAR(30),
    Marks INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- INSERT DEPARTMENT DETAILS
INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT'),
(4, 'EEE');

-- INSERT STUDENT DETAILS
INSERT INTO Students VALUES
(101, 'Arun', 1, 'Chennai', 85),
(102, 'Bala', 2, 'Madurai', 70),
(103, 'Kumar', 1, 'Salem', 90),
(104, 'Priya', 3, 'Trichy', 95),
(105, 'Divya', 2, 'Chennai', 60);

-- DISPLAY ALL STUDENTS
SELECT * FROM Students;

-- DISPLAY ALL DEPARTMENTS
SELECT * FROM Departments;


-- QUESTION 1:
-- Display students who scored more than average marks

SELECT *
FROM Students
WHERE Marks > (
    SELECT AVG(Marks)
    FROM Students
);


-- QUESTION 2:
-- Display the student who scored the highest marks

SELECT *
FROM Students
WHERE Marks = (
    SELECT MAX(Marks)
    FROM Students
);


-- QUESTION 3:
-- Display names of students belonging to CSE department

SELECT Student_Name
FROM Students
WHERE Dept_ID IN (
    SELECT Dept_ID
    FROM Departments
    WHERE Dept_Name = 'CSE'
);


-- QUESTION 4:
-- Display names of students who scored more than Bala

SELECT Student_Name
FROM Students
WHERE Marks > (
    SELECT Marks
    FROM Students
    WHERE Student_Name = 'Bala'
);


-- QUESTION 5:
-- Display departments that have at least one student

SELECT Dept_Name
FROM Departments
WHERE Dept_ID IN (
    SELECT Dept_ID
    FROM Students
);




-- CREATE DATABASE
CREATE DATABASE ViewDB;

-- USE DATABASE
USE ViewDB;

-- CREATE DEPARTMENT TABLE
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30)
);

-- CREATE STUDENT TABLE
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(30),
    Dept_ID INT,
    City VARCHAR(30),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- INSERT DEPARTMENT DETAILS
INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT'),
(4, 'EEE');

-- INSERT STUDENT DETAILS
INSERT INTO Students VALUES
(101, 'Arun', 1, 'Chennai'),
(102, 'Bala', 2, 'Madurai'),
(103, 'Kumar', 1, 'Salem'),
(104, 'Priya', 3, 'Trichy'),
(105, 'Divya', 2, 'Chennai');


-- QUESTION 1:
-- Create a view named Students_View
-- Display Student_ID, Student_Name and City

CREATE VIEW Students_View AS
SELECT Student_ID, Student_Name, City
FROM Students;


-- QUESTION 2:
-- Display all records from Students_View

SELECT *
FROM Students_View;


-- QUESTION 3:
-- Create a view named Department_Students_View
-- Display Student_Name and Dept_Name
-- Using Students and Departments tables

CREATE VIEW Department_Students_View AS
SELECT
    Students.Student_Name,
    Departments.Dept_Name
FROM Students
JOIN Departments
ON Students.Dept_ID = Departments.Dept_ID;


-- DISPLAY ALL RECORDS FROM SECOND VIEW

SELECT *
FROM Department_Students_View;
