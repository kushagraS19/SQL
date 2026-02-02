CREATE DATABASE personal_expense_tracker;
USE personal_expense_tracker;

CREATE TABLE user(
	user_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE categories(
	category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE expenses(
	expense_id INT PRIMARY KEY,
    user_id INT,
    category_id INT,
    amount DECIMAL(10,2),
    expense_date DATE,
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO user VALUES
(1, 'Aman'),
(2, 'Riya');

INSERT INTO categories VALUES
(101, 'Food'),
(102, 'Travel'),
(103, 'Shopping');

INSERT INTO expenses VALUES
(1, 1, 101, 250.00, '2026-02-01'),
(2, 1, 103, 1200.00, '2026-02-02'),
(3, 2, 101, 300.00, '2026-02-02'),
(4, 1, 102, 800.00, '2026-02-03'),
(5, 2, 103, 1500.00, '2026-02-04');

INSERT INTO user VALUES
(3, 'Kabir'),
(4, 'Sneha'),
(5, 'Arjun');

INSERT INTO categories VALUES
(104, 'Bills'),
(105, 'Entertainment'),
(106, 'Health'),
(107, 'Education');

INSERT INTO expenses VALUES
(6, 3, 101, 180.00, '2026-02-05'),
(7, 4, 102, 950.00, '2026-02-05'),
(8, 5, 103, 2100.00, '2026-02-06'),
(9, 1, 104, 3000.00, '2026-02-06'),
(10, 2, 105, 450.00, '2026-02-07'),
(11, 3, 106, 700.00, '2026-02-07'),
(12, 4, 101, 220.00, '2026-02-08'),
(13, 5, 102, 1200.00, '2026-02-08'),
(14, 1, 103, 850.00, '2026-02-09'),
(15, 2, 104, 2600.00, '2026-02-09'),
(16, 3, 105, 300.00, '2026-02-10'),
(17, 4, 106, 400.00, '2026-02-10'),
(18, 5, 107, 5000.00, '2026-02-11'),
(19, 1, 101, 190.00, '2026-02-11'),
(20, 2, 102, 780.00, '2026-02-12'),
(21, 3, 103, 1400.00, '2026-02-12'),
(22, 4, 104, 3100.00, '2026-02-13'),
(23, 5, 105, 600.00, '2026-02-13'),
(24, 1, 106, 350.00, '2026-02-14'),
(25, 2, 107, 4200.00, '2026-02-14'),
(26, 3, 101, 160.00, '2026-02-15'),
(27, 4, 102, 890.00, '2026-02-15'),
(28, 5, 103, 1750.00, '2026-02-16'),
(29, 1, 104, 2800.00, '2026-02-16'),
(30, 2, 105, 520.00, '2026-02-17'),
(31, 3, 106, 650.00, '2026-02-17'),
(32, 4, 107, 4800.00, '2026-02-18'),
(33, 5, 101, 240.00, '2026-02-18'),
(34, 1, 102, 910.00, '2026-02-19'),
(35, 2, 103, 1300.00, '2026-02-19'),
(36, 3, 104, 2950.00, '2026-02-20'),
(37, 4, 105, 410.00, '2026-02-20'),
(38, 5, 106, 720.00, '2026-02-21'),
(39, 1, 107, 5300.00, '2026-02-21'),
(40, 2, 101, 260.00, '2026-02-22');

# TOTAL MONEY SPEND BY PER USER -->

SELECT name, SUM(amount) AS total_spent
FROM expenses as e
JOIN user as u
ON u.user_id = e.user_id
GROUP BY u.name;

# ALL EXPENSES WITH USER & CATEGORY -->

SELECT name,category_name, amount, expense_date
FROM expenses as e
JOIN user as u
ON u.user_id = e.user_id
JOIN categories as c
ON c.category_id = e.category_id;

# TOTAL SPENT PER CATEGORY -->

SELECT category_name, SUM(amount) as total_spent
FROM expenses as e
JOIN categories as c
ON c.category_id = e.category_id
GROUP BY c.category_name;

# MOST EXPENSIVE CATEGORY -->

SELECT category_name, SUM(amount) as total_spend
FROM expenses as e
JOIN categories as c
ON c.category_id = e.category_id
GROUP BY c.category_name
ORDER BY total_spend DESC
LIMIT 1;

# DAILY SPENDING TREND PER USER

SELECT name ,expense_date, SUM(amount) as total_spend
FROM expenses
JOIN user as u
ON u.user_id = expenses.user_id
GROUP BY u.name, expense_date
ORDER BY expense_date;	

# AVERAGE EXPENSE PER TRANSACTION -->

SELECT AVG(amount) as avg_amount
FROM expenses;