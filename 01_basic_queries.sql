SELECT customer_id,first_name,last_name,email FROM customers ORDER BY customer_id LIMIT 20;
SELECT product_name,unit_price,stock_quantity FROM products WHERE is_active=TRUE ORDER BY unit_price DESC;
SELECT DISTINCT city FROM customer_addresses ORDER BY city;