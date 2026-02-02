# INNER JOIN -->

USE college;

CREATE TABLE student_3(
	student_id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO student_3
(student_id, name)
VALUES
(101, "Kushagra Saini"),
(102, "Saloni Chouhan"),
(103, "Rishi Yadav"),
(104, "Vedansh Goyal");

CREATE TABLE course(
	student_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

INSERT INTO course
(student_id, course_name)
VALUES
(102, "Computer Science and Engineering"),
(103, "Cyber Security"),
(105, "Forensic Science");

SELECT * 
FROM student_3 as s
INNER JOIN course as c
ON s.student_id = c.student_id;

#___________________________________________________________________________________________________________________________________________

# LEFT JOIN -->

SELECT *
FROM student_3 as s
LEFT JOIN course as c
ON s.student_id = c.student_id;

#__________________________________________________________________________________________________________________________________________

# RIGHT JOIN -->

SELECT *
FROM student_3 as s
RIGHT JOIN course as c
ON s.student_id = c.student_id;

#___________________________________________________________________________________________________________________________________________

# FULL JOIN -->

SELECT *
FROM student_3 as s
LEFT JOIN course as c
ON s.student_id = c.student_id
UNION
SELECT *
FROM student_3 as s
RIGHT JOIN course as c
ON s.student_id = c.student_id;

#_________________________________________________________________________________________________________________________________________

# LEFT EXCLUSIVE JOIN -->

SELECT *
FROM student_3 as s
LEFT JOIN course as c
ON s.student_id = c.student_id
WHERE c.student_id IS NULL;

#_______________________________________________________________________________________________________________________________

# RIGHT EXCLUSIVE JOIN --> 

SELECT *
FROM student_3 as s
RIGHT JOIN course as c
ON s.student_id = c.student_id
WHERE s.student_id IS NULL;

#__________________________________________________________________________________________________________________________________

# SELF JOIN -->

CREATE TABLE employee(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO employee
(id, name, manager_id)
VALUES
(101, "Kushagra Saini", 102),
(102, "Saloni Chouhan", NULL),
(103, "Rishi Yadav", 104),
(104, "Vedansh Goyal", 102);

SELECT a.name as manager_name , b.name
FROM employee as a
JOIN employee as b
ON a.id = b.manager_id;

#__________________________________________________________________________________________________________________

# UNION -->

SELECT id FROM employee
UNION ALL
SELECT manager_id FROM employee