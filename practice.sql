# Write a query to find avg marks in each city in ascending order.

CREATE DATABASE practice;

USE practice;

CREATE TABLE student(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    city VARCHAR(20)
);

INSERT INTO student
(id, name, marks, city)
VALUES
(101, "Saloni Chouhan",95,"Indore"),
(102, "Kushagra Saini", 80,"Indore"),
(103, "Prathamesh Deshmukh",65,"Pune"),
(104, "Kanak Patidar",26, "Khandwa"),
(105, "Loki Jaiswal", 55, "Khandwa"),
(106, "HEHE", 78, "Pune");

SELECT city, AVG(marks) 
FROM 
student
GROUP BY city
ORDER BY AVG(marks) ASC;

#__________________________________________________________________________________________________________________________________

# For a table, find the total payment according to each payment method.

CREATE TABLE payment(
	cust_id INT PRIMARY KEY,
    name VARCHAR(50),
    mode VARCHAR(20),
    city VARCHAR(20)
);

INSERT INTO payment
(cust_id, name, mode, city)
VALUES
(101, "Olivia Barrett", "Netbanking", "Portland"),
(102, "Ethan Sinclair", "Credit Card", "Miami"),
(103, "Maya Hermandez", "Credit Card", "Seattle"),
(104, "Liam Donovan", "Netbanking", "Indore"),
(105, "hhe", "Credit Card", "Muh se"),
(106, "huh", "Debit Card", "nhi batana"),
(107, "heh", "Debit Card", "hahahahah"),
(108, "hih", "Netbanking", "jiijij"),
(109, "hah", "Netbanking", "INodre"),
(110, "hyh", "Debit Card", "Delhi");

SELECT mode, COUNT(name) 
FROM payment 
GROUP BY mode;

#_______________________________________________________________________________________________________________________________
#__________________________________________________________________________________________________________________________________

# ALTER queries --> 

CREATE TABLE st_details(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    city VARCHAR(20)
);

INSERT INTO st_details
(id, name, marks, city)
VALUES
(101, "Saloni Chouhan",95,"Indore"),
(102, "Kushagra Saini", 80,"Indore"),
(103, "Prathamesh Deshmukh",65,"Pune"),
(104, "Kanak Patidar",26, "Khandwa"),
(105, "Loki Jaiswal", 55, "Khandwa"),
(106, "HEHE", 78, "Pune");

ALTER TABLE st_details
ADD COLUMN age INT NOT NULL DEFAULT 19;

ALTER TABLE st_details
MODIFY age VARCHAR(2);

ALTER TABLE st_details
CHANGE COLUMN age umar INT;

ALTER TABLE st_details
DROP COLUMN umar;

ALTER TABLE st_details
RENAME to student_details;

select * from student_details;

#_______________________________________________________________________________________________________________________--

# change column name, delete rows and delete column in a table

CREATE TABLE db(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    grade VARCHAR(5)
);

INSERT INTO db
(id, name , marks, grade)
VALUES
(101, "Kushagra Saini", 90, "A+"),
(102, "Saloni Chouhan", 95, "A++"),
(103, "Prathamesh Deshmukh", 75, "B+"),
(104, "Kanak Patidar", 70, "B+"),
(105, "Lokendra Jaiswal", 55, "B"),
(106, "Rishi Yadav", 78, "B+"),
(107, "Vedansh Goyal", 45, "C+");

ALTER TABLE db
CHANGE COLUMN full_name Full_name VARCHAR(50);

DELETE FROM db
WHERE marks < 80;

ALTER TABLE db
DROP COLUMN grade;

SELECT * FROM db;