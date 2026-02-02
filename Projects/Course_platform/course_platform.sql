CREATE DATABASE  course_platform;
USE course_platform;

CREATE TABLE user(
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    role ENUM("student","instructor"),
    join_date DATE
);

CREATE TABLE categories(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
);

CREATE TABLE courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2),
    instructor_id INT,
    category_id INT,
    FOREIGN KEY (instructor_id) REFERENCES user(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE lessons(
	lesson_id INT PRIMARY KEY AUTO_INCREMENT,
    lesson_title VARCHAR(100),
    duration_minutes INT,
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE enrollments(
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    completion_status BOOLEAN DEFAULT FALSE,
	FOREIGN KEy (student_id) REFERENCES user(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE certificates(
	certificate_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT UNIQUE,
    issue_date DATE,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO user
(user_name, email, role, join_date)
VALUES
('Aman', 'aman@mail.com', 'student', '2025-01-10'),
('Riya', 'riya@mail.com', 'student', '2025-01-12'),
('Dr. Sharma', 'sharma@mail.com', 'instructor', '2024-12-01'),
('Priya Mehta', 'priya@mail.com', 'instructor', '2024-11-20'),
('Karan', 'karan@mail.com', 'student', '2025-02-10'),
('Sneha', 'sneha@mail.com', 'student', '2025-02-11'),
('Rahul Verma', 'rahul@mail.com', 'instructor', '2024-10-05'),
('Neha Kapoor', 'neha@mail.com', 'instructor', '2024-09-15');

SELECT user_id, user_name, role FROM user;
SELECT category_id, category_name FROM categories;


INSERT INTO categories (category_name) VALUES
('Technology'),
('Business'),
('Design');

INSERT INTO courses
(title, description, price, instructor_id, category_id) 
VALUES
('SQL Mastery', 'Learn SQL from basics to advanced', 1999.00, 3, 1),
('Startup Basics', 'Business foundations', 1499.00, 4, 2),
('UI/UX Design', 'Design principles', 1799.00, 4, 3),
('Python for Beginners', 'Start coding with Python', 1299.00, 7, 1),
('Advanced Marketing', 'Digital marketing strategies', 1599.00, 8, 2),
('Graphic Design Pro', 'Master Photoshop & Illustrator', 1899.00, 8, 3);

SELECT * FROM courses;

INSERT INTO lessons 
(lesson_title, duration_minutes, course_id) 
VALUES
('Intro to SQL', 20, 13),
('Joins Deep Dive', 35, 13),
('Indexes', 25, 13),
('What is a Startup?', 30, 14),
('Wireframing Basics', 40, 15),
('Variables in Python', 25, 16),
('Loops in Python', 30, 16),
('SEO Basics', 35, 17),
('Brand Strategy', 40, 17),
('Color Theory', 30, 18),
('Typography', 45, 18);

INSERT INTO enrollments (student_id, course_id, enrollment_date, completion_status) VALUES
(1, 13, '2025-02-01', TRUE),
(2, 13, '2025-02-02', FALSE),
(1, 14, '2025-02-05', TRUE),
(2, 14, '2025-02-07', FALSE),
(5, 16, '2025-03-01', TRUE),
(6, 18, '2025-03-02', FALSE),
(1, 17, '2025-03-05', TRUE),
(2, 16, '2025-03-06', FALSE),
(5, 13, '2025-03-07', TRUE),
(6, 17, '2025-03-08', TRUE);

SELECT * FROM enrollments;

INSERT INTO certificates (enrollment_id, issue_date) VALUES
(11, '2025-03-01'),
(13, '2025-03-10'),
(15, '2025-04-01'),
(17, '2025-04-05');

# TOP 3 COURSES BY ENROLLMENT -->

SELECT c.title , COUNT(e.student_id) as students
FROM courses as c
JOIN enrollments as e
ON c.course_id = e.course_id
GROUP BY c.title
ORDER BY students DESC
LIMIT 3;

# INSTRUCTOR WITH HIGHEST TOTAL STUDENTS -->

SELECT u.user_name as Instructor , COUNT(e.student_id) as total_students
FROM courses as c
JOIN user as u ON c.instructor_id = u.user_id
JOIN enrollments AS e ON c.course_id = e.course_id
GROUP BY u.user_name
ORDER BY total_students DESC
LIMIT 1;

# TOTAL REVENUE PER INSTRUCTOR -->

SELECT u.user_name as instructor, SUM(c.price) as revenue
FROM courses as c
JOIN user as u ON c.instructor_id = u.user_id
GROUP BY u.user_name
ORDER BY revenue DESC;

# COURSES WITH MORE THAN 2 LESSONS -->

SELECT c.title as course , COUNT(l.lesson_id) as total_lessons
FROM courses as c
JOIN lessons as l
ON c.course_id = l.course_id
GROUP BY c.title
HAVING total_lessons > 2;

# STUDENT ENROLLED IN MULTIPLE COURSES -->

SELECT u.user_name as student, COUNT(e.enrollment_id) as total_courses
FROM enrollments as e
JOIN user as u
ON u.user_id = e.student_id
GROUP BY u.user_name;

# COURSES WITH ZERO ENROLLMENTS -->

SELECT c.title
FROM courses as c
LEFT JOIN enrollments as e
ON c.course_id = e.course_id
WHERE e.course_id IS NULL;

# COMPLETION RATE PER COURSE -->

SELECT 
	c.title,
    SUM(CASE WHEN e.completion_status = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(e.student_id) as completion_rate
    FROM courses as c
    JOIN enrollments as e
    ON c.course_id = e.course_id
    GROUP BY c.title;
    
# AVERAGE COURSE PRICE PER CATEGORY -->

SELECT cat.category_name, AVG(c.price) as average_price
FROM courses as c
JOIN categories as cat
ON c.category_id = cat.category_id
GROUP BY cat.category_name;

# STUDENT WHO NEVER COMPLETED ANY COURSE -->

SELECT DISTINCT u.user_name
FROM user as u
JOIN enrollments as e
ON u.user_id = e.student_id
WHERE u.user_id NOT IN (
	SELECT student_id FROM enrollments WHERE completion_status = TRUE
);

# MONTHLY ENROLLMENTS TREND -->

SELECT MONTH(enrollment_date) as month, COUNT(*) as total_enrollments
FROM enrollments
GROUP BY month
ORDER BY month;