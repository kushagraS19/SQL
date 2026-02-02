CREATE DATABASE college;

USE college;

CREATE TABLE student(
	rollNo INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

INSERT INTO student VALUES(1,"Kushagra");
INSERT INTO student (rollNo, name) VALUES (2, "Saini");
INSERT INTO student (rollNo, name) VALUES (3,"Hehe"),(4,"Haha");
INSERT INTO student VALUES(5,"Kushagra");
INSERT INTO student VALUES(6,"Saloni Chouhan");

SELECT * FROM student;

CREATE TABLE customer(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    product_purchased VARCHAR(50) NOT NULL
);

INSERT INTO customer (id, name, product_purchased)
VALUES
(1,"Kushagra Saini","Boat rockerz 480 pro"),
(2, "Saloni Chouhan", "GoBoult Soniq"),
(3,"Neera","Couple photo frame");

SELECT * FROM customer;

CREATE TABLE temp1(
	id INT,
    name VARCHAR(50),
    city VARCHAR(20),
    cityId INT UNIQUE,
    salary INT DEFAULT 25000,
    PRIMARY KEY (id)
);

INSERT INTO temp1
(id, name,cityId, city, salary)
VALUES
(101, "Kushagra",1, "Indore", 30000),
(102, "Saini",3, "Hyderabad",40000);
INSERT INTO temp1 VALUES (103,"Hehe","Delhi",2,50000);

SELECT * FROM temp1;

CREATE TABLE cities(
	id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO cities
(id, name)
VALUES
(1,"Indore"),
(2, "Delhi"),
(3,"Hyderabad");

INSERT INTO cities
(id, name)
VALUES 
(4,"Mumbai"),
(5,"Delhi"),
(6, "Indore"),
(7, "Hyderabad"),
(8, "Mumbai");

CREATE TABLE temp2(
	id INT,
    name VARCHAR(50),
    city VARCHAR(20),
    cityId INT UNIQUE,
    salary INT DEFAULT 25000,
    PRIMARY KEY (id),
    foreign key (cityId) references cities (id)
);
INSERT INTO temp2
(id, name,cityId, city, salary)
VALUES
(101, "Kushagra",1, "Indore", 30000),
(102, "Saini",3, "Hyderabad",40000);
INSERT INTO temp2 VALUES (103,"Hehe","Delhi",2,50000);

SELECT * FROM temp2;
SELECT * FROM cities;

CREATE TABLE emp(
	id INT,
    salary INT DEFAULT 25000
);
INSERT INTO emp (id) VALUES (101);

SELECT * FROM emp;

CREATE TABLE city(
	id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT CHECK (age >= 18)
);
INSERT INTO city VALUES (101,"Indore", 19);

SELECT * FROM cities WHERE name = "Mumbai";
SELECT * FROM cities WHERE (id > 2 AND id < 6);