SELECT * FROM orders WHERE order_date::date BETWEEN DATE '2025-01-01' AND DATE '2026-12-31';
SELECT * FROM customers WHERE segment_id IN(3,4) AND email LIKE '%@example.kz';
SELECT * FROM products WHERE unit_price BETWEEN 50000 AND 250000 ORDER BY unit_price DESC;