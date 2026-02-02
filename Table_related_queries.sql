# UPDATE -->

USE college;

UPDATE student 
SET grade = "O"
WHERE grade = "A";

UPDATE student
SET marks = 92
WHERE id = 104;

UPDATE student
SET grade = "B"
WHERE marks BETWEEN 80 AND 90;

UPDATE student 
SET marks = marks + 1;

UPDATE student 
SET marks = 10, grade = "F"
WHERE id = 106;

SELECT * FROM student;

#___________________________________________________________________________________________________________________________________________

# DELETE --> 

DELETE FROM student
WHERE marks < 12;

SELECT * FROM student;

#________________________________________________________________________________________________________________________________________________

# FOREIGN KEY -->

CREATE TABLE dept(
	id INT PRIMARY KEY,
    name VARCHAR(20)
);

CREATE TABLE teachers(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) references dept (id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

INSERT INTO dept
(id, name)
VALUES
(101, "Science"),
(102, "Hindi"),
(103, "English");

UPDATE dept
SET id = 104
WHERE name = "English";

DELETE FROM dept
WHERE name = "Hindi";

INSERT INTO teachers
(id, name, dept_id)
VALUES
(101, "Kushagra Saini",101),
(102, "Kushagra Saini", 101),
(103, "Kushagra Saini", 103),
(104, "Kushagra Saini", 102),
(105, "Kushagra Saini", 102);


SELECT * FROM teachers;

#_____________________________________________________________________________________________________________________________________

# ALTER -->

ALTER TABLE students
ADD COLUMN age INT;

ALTER TABLE students
DROP COLUMN age;

ALTER TABLE students
RENAME TO student_2;

ALTER TABLE student_2
RENAME COLUMN age TO umar;

UPDATE student_2
SET umar = 0
WHERE umar IS NULL;

ALTER TABLE student_2
MODIFY umar INT NOT NULL;

SELECT * FROM student_2;

#_____________________________________________________________________________________________________________________

# TRUNCATE --> 
# Deletes the data of a table.

TRUNCATE TABLE student_2;