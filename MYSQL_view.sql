CREATE VIEW view1 AS
SELECT id, name, marks FROM student;

DROP VIEW view1;

SELECT * FROM view1
WHERE marks > 90;