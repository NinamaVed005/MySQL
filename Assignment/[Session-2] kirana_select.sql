/* 
	General kirana store
	Date :- 18/12/2026
    Purpose :- counting stock values and price hike 
    
*/

USE  kirana_store_db;

-- shows product name as item, category as selection and unit price inr as price
SELECT product_name AS Item,
 category AS Selection,
 unit_price_inr AS 'Price(RS)'
 FROM products;
 
 
-- shows stock value inr and price after 5pct hike
SELECT product_name,
  unit_price_inr * stock_qty AS stock_value_inr,
  unit_price_inr * 1.05 AS price_after_5pct_hike
  FROM products;
  
  
# SELECT product_id, product_name FROM products;

INSERT IGNORE INTO products (product_id, product_name, category, unit_price_inr, stock_qty) VALUES
(9, 'Atta', 'Grains', 240.00, 35),
(10, 'Kolam', 'Grains', 65.00, 80),
(11, 'Sun Oil', 'Oils', 145.00, 50),
(12, 'Chips', 'Snacks', 20.00, 120);

SELECT * FROM products;

SELECT * FROM sales;




  

  
  
  
  