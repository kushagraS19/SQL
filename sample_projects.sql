CREATE DATABASE sample_projects;
USE sample_projects;

CREATE TABLE students(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    subject VARCHAR(50),
    marks INT
);

INSERT INTO students
(id, name, subject, marks)
VALUES
(1, 'Aman', 'Math', 78),
(2, 'Riya', 'Science', 92),
(3, 'Kabir', 'English', 67),
(4, 'Sneha', 'Math', 88),
(5, 'Arjun', 'Science', 45);

SELECT * FROM students;

SELECT * FROM students
WHERE marks > 80;

SELECT * FROM students
WHERE marks < 40;

SELECT *
FROM students
WHERE subject = "Math";

SELECT *
FROM students
ORDER BY marks DESC;

UPDATE students
SET marks = marks + 5
WHERE subject = "english";

DELETE from students
WHERE id = 5;

#________________________________________________________________________________________________________________---

CREATE TABLE students_1 (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students_1(student_id)
);

INSERT INTO students_1 VALUES
(1, 'Aman', 20),
(2, 'Riya', 21),
(3, 'Kabir', 19);

INSERT INTO students_1 VALUE (4, "Kushagra", 66);

INSERT INTO courses VALUES
(101, 'Math', 1),
(102, 'Science', 2),
(103, 'English', 1),
(104, 'History', 3);

SELECT name , course_name 
FROM students_1 as s
LEFT JOIN courses as c
ON s.student_id = c.student_id;

SELECT name, COUNT(course_id) AS total_courses
FROM students_1 as s
LEFT JOIN courses as c
ON s.student_id = c.student_id
GROUP BY s.name;