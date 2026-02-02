SELECT * FROM student;

SELECT avg(marks) FROM student;

INSERT INTO student VALUE (106, "hehe", 90, "A+", "IT");

SELECT name, marks
FROM student
WHERE marks > (SELECT avg(marks) FROM student);

#___________________________________________________________________________________________________

# Student with even rollNo -->

SELECT name, id
FROM student
WHERE id %  2 = 0;

SELECT name , id
FROM student
WHERE id in (
	SELECT id 
    FROM student
    WHERE id % 2 = 0
);

#_____________________________________________________________________________________________

# MAX marks of each department

SELECT MAX(marks)
FROM (SELECT * 
FROM student
WHERE dep = "IT") as temp;

SELECT MAX(marks)
FROM student
WHERE dep = "IT";