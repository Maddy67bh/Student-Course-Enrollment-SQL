CREATE DATABASE student_management;
USE student_management;
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50)
);

DESCRIBE Students;
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    department VARCHAR(50),
    credits INT
);
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(2),

    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
DESCRIBE Students;
DESCRIBE Courses;
DESCRIBE Enrollments;
INSERT INTO Students (student_id, first_name, last_name, gender, age, city) VALUES
(101,'Aarav','Sharma','Male',20,'Hyderabad'),
(102,'Priya','Reddy','Female',21,'Hyderabad'),
(103,'Rahul','Verma','Male',22,'Delhi'),
(104,'Sneha','Patel','Female',20,'Mumbai'),
(105,'Aditya','Singh','Male',23,'Bangalore'),
(106,'Meera','Kapoor','Female',21,'Pune'),
(107,'Rohan','Das','Male',22,'Chennai'),
(108,'Anjali','Gupta','Female',20,'Hyderabad');
INSERT INTO Courses (course_id, course_name, department, credits) VALUES
(201,'Database Systems','Computer Science',4),
(202,'Data Structures','Computer Science',4),
(203,'Machine Learning','AI',3),
(204,'Operating Systems','Computer Science',4),
(205,'Statistics','Mathematics',3);
INSERT INTO Enrollments (enrollment_id, student_id, course_id, semester, grade) VALUES
(1,101,201,'Fall 2025','A'),
(2,101,202,'Fall 2025','B'),
(3,102,201,'Fall 2025','A'),
(4,102,203,'Fall 2025','A'),
(5,103,202,'Fall 2025','C'),
(6,103,204,'Fall 2025','B'),
(7,104,201,'Fall 2025','A'),
(8,105,205,'Fall 2025','B'),
(9,106,203,'Fall 2025','A'),
(10,107,202,'Fall 2025','B'),
(11,108,201,'Fall 2025','A'),
(12,108,204,'Fall 2025','A');
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Students;
SELECT first_name, last_name
FROM Students;
SELECT *
FROM Students
WHERE city = 'Hyderabad';
SELECT *
FROM Students
WHERE gender = 'Female';
SELECT *
FROM Students
WHERE age > 21;
SELECT *
FROM Students
WHERE age BETWEEN 20 AND 22;
SELECT *
FROM Students
WHERE first_name LIKE 'A%';
SELECT *
FROM Students
WHERE city LIKE '%i';
SELECT DISTINCT city
FROM Students;SELECT DISTINCT city
FROM Students;
SELECT *
FROM Students
ORDER BY age;
SELECT *
FROM Students
ORDER BY age DESC;
SELECT COUNT(*) AS Total_Students
FROM Students;
SELECT AVG(age) AS Average_Age
FROM Students;
SELECT MAX(age) AS Oldest
FROM Students;
SELECT MIN(age) AS Youngest
FROM Students;
SELECT MIN(age) AS Youngest
FROM Students;
SELECT
    s.first_name,
    s.last_name
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE c.course_name='Database Systems';
SELECT
    s.first_name,
    s.last_name
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE c.course_name='Database Systems';
SELECT
    s.first_name,
    c.course_name,
    c.department
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE c.department='Computer Science';
SELECT
    s.student_id,
    s.first_name,
    c.course_name
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id=e.student_id
LEFT JOIN Courses c
ON e.course_id=c.course_id;
SELECT
    s.student_id,
    s.first_name
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id=e.student_id
WHERE e.student_id IS NULL;
SELECT
    c.course_name,
    s.first_name
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id=e.course_id
LEFT JOIN Students s
ON e.student_id=s.student_id;
SELECT
    city,
    COUNT(*) AS Total_Students
FROM Students
GROUP BY city;
SELECT
    c.course_name,
    COUNT(e.student_id) AS Students
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;
SELECT
    department,
    COUNT(*) AS Total_Courses
FROM Courses
GROUP BY department;
SELECT
    city,
    AVG(age) AS Average_Age
FROM Students
GROUP BY city;
SELECT
    department,
    SUM(credits) AS Total_Credits
FROM Courses
GROUP BY department;
SELECT
    city,
    COUNT(*) AS Total
FROM Students
GROUP BY city
HAVING COUNT(*)>2;
SELECT
    c.course_name,
    COUNT(*) AS Total
FROM Courses c
JOIN Enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name
HAVING COUNT(*)>2;
SELECT
    student_id,
    COUNT(course_id) AS TotalCourses
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id)>1;
SELECT COUNT(*) AS TotalStudents
FROM Students;
SELECT AVG(age)
FROM Students;
SELECT MAX(age)
FROM Students;
SELECT MIN(age)
FROM Students;
SELECT SUM(credits)
FROM Courses;
SELECT
    s.first_name,
    SUM(c.credits) AS Credits
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
GROUP BY s.first_name;
SELECT
    s.first_name,
    c.course_name,
    e.grade
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE grade='A';
SELECT
    c.course_name,
    COUNT(*) AS TotalStudents
FROM Courses c
JOIN Enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name
ORDER BY TotalStudents DESC
LIMIT 1;
SELECT *
FROM Courses
WHERE credits=
(
SELECT MAX(credits)
FROM Courses
);
SELECT
    s.first_name,
    c.course_name
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE c.department='AI';
SELECT
    s.first_name,
    c.course_name,
    e.grade
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE e.grade IN ('A','B');
SELECT
    student_id,
    COUNT(course_id) AS TotalCourses
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id)=1;
SELECT
    s.first_name,
    COUNT(DISTINCT c.course_id) AS FourCreditCourses
FROM Students s
JOIN Enrollments e
ON s.student_id=e.student_id
JOIN Courses c
ON e.course_id=c.course_id
WHERE c.credits=4
GROUP BY s.first_name;
SELECT
    c.course_name,
    e.grade,
    COUNT(*) AS Students
FROM Courses c
JOIN Enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name,e.grade
ORDER BY c.course_name;
UPDATE Students
SET city = 'Hyderabad'
WHERE student_id = 103;
DELETE FROM Enrollments
WHERE student_id = 108;
DELETE FROM Students
WHERE student_id = 108;
SELECT *
FROM Enrollments
WHERE student_id = 108;
