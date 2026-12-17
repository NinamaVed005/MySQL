CREATE DATABASE kirana_store_db;

USE kirana_store_db;


-- product table
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(10),
category VARCHAR(10),
unit_price_inr DECIMAL(8,2),
stock_qty INT
);


INSERT INTO products 
values(1,'Toor Dal','Pulses', 165.00, 45),
(2,'Moong Dal', 'Pulses', 130.00, 15),
(3,'Chana Dal', 'Pulses', 95.00, 60),
(4,'Rice', 'Grains', 580.00, 12),
(5, 'Wheat', 'Grains', 155.00, 18),
(6, 'Sunflo Oil', 'Oil', 145.00, 15),
(7, 'Peanuts', 'Snacks', 55.00, 30),
(8, 'Aloo Sev', 'Snacks', 40.00, 20);


-- sales table
    CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO sales VALUES (1, 1, 9, '2026-10-02'),
(2, 2, 5, '2026-10-02'),
(3, 7, 8, '2026-10-02'),
(4, 8, 10, '2026-10-10'),
(5, 7, 1, '2026-10-05'),
(6, 5, 6, '2026-10-03'),
(7, 1, 10, '2026-10-04'),
(8,4,1,'2026-10-04'),
(9,3,9,'2026-10-01'),
(10,4,2,'2026-10-03'),
(11,6,9,'2026-10-05'),
(12,2,10,'2026-10-01'),
(13,5,4,'2026-10-05'),
(14,1,2,'2026-10-01'),
(15,2,4,'2026-10-02');


-- SHOW TABLES
SHOW TABLES;


-- discribe table
DESCRIBE products;
DESCRIBE sales;


-- select statement
SELECT * FROM products;
SELECT * FROM sales;






