USE kirana_store_db;

-- Restock Aleart 

SELECT product_name, category, stock_qty 
FROM products
WHERE stock_qty < 20;

SELECT * FROM products
WHERE unit_price_inr >=150;

-- Divali Offer

-- Version 1: WITH parentheses 
-- Row count: 5 rows

SELECT * FROM products
WHERE unit_price_inr <= 200
AND (category = 'Snacks' OR category = 'Oils');

-- Version 2: WITHOUT parentheses 
-- Row count: 5 rows

SELECT * FROM products
WHERE unit_price_inr <= 200
AND category = "Snacks"
OR category = "Oils";

-- Query on sales table

-- With NOT 
-- Return 9 rows

SELECT * FROM sales
WHERE NOT sale_date = '2026-10-02' AND quantity != 1; 


-- With <>
-- Return 9 rows

SELECT * FROM sales
WHERE sale_date <> '2026-10-02' AND quantity <> 1;
  
  

  


