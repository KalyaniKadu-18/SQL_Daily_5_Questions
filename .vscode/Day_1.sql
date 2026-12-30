create DATABASE Day_01;

USE Day_1;

CREATE TABLE Student_1 (
    s_id INT PRIMARY KEY,
    s_name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

INSERT INTO Student_1 (s_id, s_name, city, age)
VALUES
(1, 'Rahul', 'Pune', 22),
(2, 'Priya', 'Mumbai', 23),
(3, 'Amit', 'Pune', 21),
(4, 'Sneha', 'Nashik', 24),
(5, 'Rohan', 'Mumbai', 22);

SELECT * FROM Student_1;

CREATE TABLE Course_1 (
    c_id INT PRIMARY KEY,
    c_name VARCHAR(50),
    fees INT
);

INSERT INTO Course_1 (c_id, c_name, fees)
VALUES
(101, 'Python', 5000),
(102, 'Java', 7000),
(103, 'SQL', 4000),
(104, 'React', 6000);

SELECT * FROM Course_1;

CREATE TABLE Enrollment_1 (
    e_id INT PRIMARY KEY,
    s_id INT,
    c_id INT,
    marks INT,
    FOREIGN KEY (s_id) REFERENCES Student(s_id),
    FOREIGN KEY (c_id) REFERENCES Course(c_id)
);

INSERT INTO Enrollment_1 (e_id, s_id, c_id, marks)
VALUES
(1, 1, 101, 85),
(2, 2, 102, 90),
(3, 3, 103, 75),
(4, 4, 104, 88),
(5, 1, 103, 92),
(6, 5, 101, 65);

SELECT * FROM Enrollment_1;

-- 1. Display the names of students who belong to Pune.
SELECT s_name , city
FROM student_1
WHERE city = 'Pune';

-- 2. Find the second-highest marks from the Enrollment table.
SELECT max(marks) as Max_Marks
FROM Enrollment_1
WHERE marks < (
    SELECT max(marks)
    FROM Enrollment_1
);

-- 3. Display each course name and the total number of students enrolled in that course.
SELECT c.c_name, count(s.s_id) as total_count
FROM Course_1 as c
INNER JOIN Enrollment_1 as e
on c.c_id = e.c_id
INNER JOIN Student_1 AS s
on s.s_id = e.s_id
GROUP BY c.c_id;

-- 4.Find the names of students whose marks are greater than the average marks of all students.
SELECT s.s_name , e.marks
FROM Student_1 as s
inner JOIN Enrollment_1 AS e
on s.s_id = e.s_id
WHERE marks > (
    SELECT avg(marks)
    FROM Enrollment_1
);

-- 5. Display student names, course names and marks for students who scored more than 80
SELECT s.s_name , c.c_name , e.marks
FROM Student_1 as s
INNER JOIN Enrollment_1 as e
on s.s_id = e.s_id
INNER JOIN Course_1 as c
on e.c_id = c.c_id
where marks > 80;

