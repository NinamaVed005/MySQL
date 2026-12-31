CREATE DATABASE tiffin_service_db;

USE tiffin_service_db;

CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(15),
area VARCHAR(15),
plan_type VARCHAR(15)
);

CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
amount_inr INT,
FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, customer_name, area, plan_type) VALUES
(101, 'Aarav Shah',   'Navrangpura', 'Monthly'),
(102, 'Diya Patel',   'Satellite',   'Weekly'),
(103, 'Kabir Mehta',  'Bopal',       'Daily'),
(104, 'Isha Joshi',   'Maninagar',   'Monthly'),
(105, 'Rohan Desai',  'Vastrapur',   'Weekly'),
(106, 'Meera Nair',   'Thaltej',     'Daily'),
(107, 'Vivaan Rao',   'Paldi',       'Monthly'),
(108, 'Anaya Trivedi','Gota',        'Weekly');

-- 20 orders from customers 101 to 106, amounts 60 to 180
INSERT INTO orders (order_id, customer_id, order_date, amount_inr) VALUES
(1,  101, '2026-12-01', 120),
(2,  102, '2026-12-02',  80),
(3,  103, '2026-12-03',  60),
(4,  104, '2026-12-04', 150),
(5,  105, '2026-12-05',  95),
(6,  106, '2026-12-06', 180),
(7,  101, '2026-12-07', 110),
(8,  102, '2026-12-08', 140),
(9,  103, '2026-12-09',  75),
(10, 104, '2026-12-10', 160),
(11, 105, '2026-12-11', 130),
(12, 106, '2026-12-12',  90),
(13, 101, '2026-12-13', 170),
(14, 102, '2026-12-14',  65),
(15, 103, '2026-12-15', 100),
(16, 104, '2026-12-16',  85),
(17, 101, '2026-12-17', 145),
(18, 105, '2026-12-18',  70),
(19, 106, '2026-12-19', 125),
(20, 101, '2026-12-20', 105);

SELECT c.customer_name, c.area, c.plan_type, o.order_date, o.amount_inr 
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id;

SELECT c.customer_name, c.area, o.order_id
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

SELECT o.order_id, c.customer_name, c.area 
FROM orders AS o
RIGHT JOIN customers AS c ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;