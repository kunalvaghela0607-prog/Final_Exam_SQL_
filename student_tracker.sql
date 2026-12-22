DROP DATABASE IF EXISTS student_tracker;
CREATE DATABASE student_tracker;
USE student_tracker;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(50),
    phone_number VARCHAR(15),
    address VARCHAR(100),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    phone_number VARCHAR(15),
    experience_years INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(10) CHECK (status IN ('Present', 'Absent', 'Late')),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics');

INSERT INTO Faculty VALUES
(1, 'Dr. Rajesh Mehta',  'rajesh@college.edu', '9876543201', 8, 1),
(2, 'Prof. Sneha Patel', 'sneha@college.edu',  '9876543202', 6, 2),
(3, 'Prof. Amit Shah',   'amit@college.edu',   '9876543203', 3, 3),
(4, 'Prof. Karan Joshi', 'karan@college.edu',  '9876543204', 2, 1);

INSERT INTO Courses VALUES
(1, 'DBMS',               1),
(2, 'Web Development',    2),
(3, 'Electronics Basics', 3),
(4, 'Cloud Computing',    NULL);

INSERT INTO Students VALUES
(1, 'Aarav Shah',      '2004-03-12', 'Male',   'aarav@college.edu', '9811100001', 'Ahmedabad', '2022-07-15', 1),
(2, '  Rohan Desai  ', '2003-12-05', 'Male',   NULL,                '9811100002', 'Vadodara',  '2021-08-01', 1),
(3, 'Dev Patel',       '2004-01-18', 'Male',   'dev@college.edu',   '9811100003', 'Rajkot',    '2023-07-20', 2),
(4, 'Pooja Sharma',    '2005-05-09', 'Female', 'pooja@college.edu', '9811100004', 'Surat',     '2024-07-10', 3),
(5, 'Meera Joshi',     '2005-04-03', 'Female', 'meera@college.edu', '9811100005', 'Nashik',    '2024-07-10', 2);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-01-10'),
(2, 1, '2026-01-15'),
(2, 2, '2026-02-05'),
(3, 2, '2026-02-10'),
(4, 3, '2026-03-01');

INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES
(1, 1, '2026-01-05', 'Present'),
(1, 1, '2026-01-06', 'Present'),
(2, 1, '2026-01-05', 'Present'),
(2, 1, '2026-01-06', 'Present'),
(2, 1, '2026-02-05', 'Absent'),
(3, 2, '2026-01-10', 'Present'),
(3, 2, '2026-01-11', 'Absent'), (3, 2, '2026-01-12', 'Absent'), (3, 2, '2026-01-13', 'Absent'),
(3, 2, '2026-02-01', 'Absent'), (3, 2, '2026-02-02', 'Absent'), (3, 2, '2026-02-03', 'Absent'),
(3, 2, '2026-02-04', 'Absent'), (3, 2, '2026-02-05', 'Absent'), (3, 2, '2026-03-01', 'Absent'),
(3, 2, '2026-03-02', 'Absent'), (3, 2, '2026-03-03', 'Absent'),
(4, 3, '2026-03-05', 'Present'),
(4, 3, '2026-03-06', 'Present');

INSERT INTO Grades (student_id, course_id, marks_obtained, grade) VALUES
(1, 1, 95, 'A+'),
(2, 1, 80, 'A'),
(2, 2, 78, 'B+'),
(3, 2, 32, 'F');


select * from Students;
select * from Faculty;
select * from Departments;
select * from Courses;
select * from Enrollments;
select * from Attendance;
select * from Grades;

-- Tasks 
-- Question : 01 
INSERT INTO Students VALUES
(6, 'Neha Verma', '2005-06-15', 'Female', 'neha@college.edu', '9811100006', 'Surat', '2025-07-01', 1);

INSERT INTO Faculty VALUES
(5, 'Prof. Vikram Nair', 'vikram@college.edu', '9876543205', 4, 2);

INSERT INTO Courses VALUES
(5, 'Python Basics', 5);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(6, 5, '2026-03-10');

UPDATE Students
SET phone_number = '9999900001', email = 'aarav.new@college.edu'
WHERE student_id = 1;

DELETE FROM Enrollments WHERE student_id = 6;
DELETE FROM Students WHERE student_id = 6;

-- question : 02

SELECT s.student_id, s.name, d.department_name
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

SELECT s.student_id, s.name, ROUND(AVG(g.marks_obtained), 2) AS avg_marks
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY avg_marks DESC
LIMIT 10;

SELECT s.student_id, s.name,
       ROUND(AVG(a.status = 'Present') * 100, 2) AS attendance_pct
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_pct < 75;


--question : 03

SELECT s.student_id, s.name,
       ROUND(AVG(a.status = 'Present') * 100, 2) AS attendance_pct,
       MIN(g.marks_obtained) AS min_marks
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
HAVING attendance_pct < 50 AND min_marks < 40;

SELECT s.student_id, s.name,
       MAX(g.marks_obtained) AS max_marks,
       ROUND(AVG(a.status = 'Present') * 100, 2) AS attendance_pct
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
LEFT JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING MAX(g.marks_obtained) > 90 OR AVG(a.status = 'Present') = 1;

SELECT faculty_id, name
FROM Faculty
WHERE faculty_id NOT IN (
    SELECT faculty_id FROM Courses WHERE faculty_id IS NOT NULL
);


-- question :04
SELECT student_id, TRIM(name) AS name
FROM Students
ORDER BY TRIM(name) ASC;

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

SELECT c.course_name, ROUND(AVG(g.marks_obtained), 2) AS avg_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;


-- question : 05
SELECT ROUND(AVG(att_pct), 2) AS avg_attendance_pct
FROM (
    SELECT student_id,
           SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS att_pct
    FROM Attendance
    GROUP BY student_id
) AS t;

SELECT c.course_name,
       MAX(g.marks_obtained) AS highest_marks,
       MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- question : 06
SELECT f.name AS faculty_name, c.course_name
FROM Courses c
JOIN Faculty f ON c.faculty_id = f.faculty_id;

-- question : 07
SELECT s.student_id, s.name, d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;

SELECT s.student_id, s.name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

SELECT c.course_id, c.course_name
FROM Faculty f
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL;

SELECT s.student_id, s.name, g.marks_obtained
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
WHERE g.grade_id IS NULL
UNION
SELECT s.student_id, s.name, g.marks_obtained
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id
WHERE s.student_id IS NULL;

-- question : 08
SELECT s.name, g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);

SELECT course_name
FROM Courses
WHERE faculty_id IN (
    SELECT faculty_id FROM Faculty WHERE experience_years >= 5
);

SELECT student_id, name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Attendance
    WHERE status = 'Absent'
    GROUP BY student_id
    HAVING COUNT(*) > 10
);

-- question : 09
SELECT MONTH(attendance_date) AS att_month,
       COUNT(*) AS total_classes,
       SUM(status = 'Present') AS present_count
FROM Attendance
GROUP BY MONTH(attendance_date)
ORDER BY att_month;

SELECT name, admission_date,
       TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

SELECT attendance_id, student_id,
       DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date,
       status
FROM Attendance;


-- question : 10
UPDATE Faculty SET name = UPPER(name) WHERE faculty_id > 0;

UPDATE Students SET name = TRIM(name) WHERE student_id > 0;

UPDATE Students SET email = 'Email Not Provided' WHERE email IS NULL;

--question : 11
SELECT student_id, SUM(marks_obtained) AS total_marks,
       RANK() OVER (ORDER BY SUM(marks_obtained) DESC) AS rnk
FROM Grades
GROUP BY student_id;

SELECT course_id, attendance_date,
       AVG(status = 'Present') OVER (PARTITION BY course_id ORDER BY attendance_date) * 100 AS cum_pct
FROM Attendance;

SELECT MONTH(enrollment_date) AS m, COUNT(*) AS total,
       SUM(COUNT(*)) OVER (ORDER BY MONTH(enrollment_date)) AS running_total
FROM Enrollments
GROUP BY MONTH(enrollment_date);

-- question : 12
SELECT student_id, marks_obtained,
       CASE
           WHEN marks_obtained > 90 THEN 'Excellent'
           WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Grades;

SELECT student_id,
       ROUND(AVG(status = 'Present') * 100, 2) AS attendance_pct,
       CASE
           WHEN AVG(status = 'Present') * 100 > 80 THEN 'Regular'
           WHEN AVG(status = 'Present') * 100 BETWEEN 50 AND 80 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_status
FROM Attendance
GROUP BY student_id;
