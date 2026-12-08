-- RFM segmentation
WITH rfm AS (SELECT c.customer_id,c.first_name,c.last_name,CURRENT_DATE-MAX(o.order_date::date) recency_days,COUNT(o.order_id) frequency,COALESCE(SUM(o.total_amount),0) monetary FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.first_name,c.last_name) SELECT *,CASE WHEN recency_days<=90 AND frequency>=4 AND monetary>=500000 THEN 'VIP' WHEN recency_days<=180 AND frequency>=2 THEN 'Loyal' WHEN recency_days>365 THEN 'At Risk' ELSE 'Regular' END rfm_segment FROM rfm ORDER BY monetary DESC;
-- CLV proxy
SELECT c.customer_id,c.first_name,c.last_name,COALESCE(SUM(o.total_amount) FILTER(WHERE o.order_status<>'Cancelled'),0) clv_proxy FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.first_name,c.last_name ORDER BY clv_proxy DESC LIMIT 20;
-- Repeat buyers
SELECT customer_id,COUNT(*) orders_count,SUM(total_amount) spend FROM orders WHERE order_status<>'Cancelled' GROUP BY customer_id HAVING COUNT(*)>1 ORDER BY orders_count DESC;
-- Average check by month
SELECT DATE_TRUNC('month',order_date) month,COUNT(*) orders_count,ROUND(AVG(total_amount),2) average_check,SUM(total_amount) revenue FROM orders WHERE order_status<>'Cancelled' GROUP BY DATE_TRUNC('month',order_date) ORDER BY month;
-- Churn proxy: no order in last 180 days
SELECT c.customer_id,c.first_name,c.last_name,MAX(o.order_date) last_order FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.first_name,c.last_name HAVING MAX(o.order_date) IS NULL OR MAX(o.order_date)<CURRENT_DATE-INTERVAL '180 days';
-- Coupon performance
SELECT cp.coupon_code,COUNT(o.order_id) used_orders,SUM(o.discount_amount) discount_cost,SUM(o.total_amount) net_revenue FROM coupons cp LEFT JOIN orders o ON o.coupon_id=cp.coupon_id GROUP BY cp.coupon_code ORDER BY net_revenue DESC;
-- Segment performance
SELECT s.segment_name,COUNT(DISTINCT c.customer_id) customers,COUNT(o.order_id) orders_count,COALESCE(SUM(o.total_amount),0) revenue FROM customer_segments s LEFT JOIN customers c ON c.segment_id=s.segment_id LEFT JOIN orders o ON o.customer_id=c.customer_id GROUP BY s.segment_name ORDER BY revenue DESC;