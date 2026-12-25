-- NaijaBiz Analytics (synthetic data)
-- 1. Overall KPIs
SELECT COUNT(*) orders, COUNT(DISTINCT customer_id) customers,
 SUM(revenue_ngn) revenue, SUM(profit_ngn) profit,
 ROUND(100.0*SUM(profit_ngn)/SUM(revenue_ngn),2) margin_pct,
 ROUND(AVG(revenue_ngn)) avg_order_ngn
FROM sales;
-- 2. Revenue by state
SELECT state, COUNT(*) orders, SUM(revenue_ngn) revenue
FROM sales GROUP BY state ORDER BY revenue DESC;
-- 3. Revenue by channel
SELECT channel, COUNT(*) orders, SUM(revenue_ngn) revenue,
 ROUND(100.0*AVG(returned),2) return_rate_pct
FROM sales GROUP BY channel ORDER BY revenue DESC;
-- 4. Category performance
SELECT category, SUM(revenue_ngn) revenue, SUM(profit_ngn) profit
FROM sales GROUP BY category ORDER BY revenue DESC;
-- 5. Monthly trend
SELECT month, COUNT(*) orders, SUM(revenue_ngn) revenue
FROM sales GROUP BY month ORDER BY month;
-- 6. Payment mix
SELECT payment, COUNT(*) orders, SUM(revenue_ngn) revenue
FROM sales GROUP BY payment ORDER BY revenue DESC;
-- 7. Top customers
SELECT customer_id, COUNT(*) orders, SUM(revenue_ngn) lifetime_value
FROM sales GROUP BY customer_id ORDER BY lifetime_value DESC LIMIT 20;
