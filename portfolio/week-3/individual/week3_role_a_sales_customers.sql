-- ==========================================
-- DACA Week 3 Group Work — Role A: Sales + Customers (INNER JOIN)
-- ==========================================

-- 1. Simple INNER JOIN: customers who have bought something
SELECT
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    s.sale_id,
    s.sale_date,
    s.total_price
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
LIMIT 20;

-- 2. TOP 10 customers by total spend
SELECT
    c.first_name || ' ' || c.last_name AS customer,
    c.city,
    COUNT(DISTINCT s.sale_id) AS purchase_count,
    SUM(s.total_price) AS total_spend
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
ORDER BY total_spend DESC
LIMIT 10;

-- 3. Sales by city
SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(s.sale_id) AS purchases,
    SUM(s.total_price) AS total_spend
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_spend DESC;

-- 4. Sales by loyalty tier
SELECT
    c.loyalty_tier,
    COUNT(DISTINCT c.customer_id) AS customers,
    SUM(s.total_price) AS total_spend
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.loyalty_tier
ORDER BY total_spend DESC;

-- 5. Advanced Extension: customers whose total spend is above average
SELECT
    c.first_name || ' ' || c.last_name AS customer,
    SUM(s.total_price) AS total_spend
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.total_price) > (
    SELECT AVG(customer_spend)
    FROM (
        SELECT SUM(total_price) AS customer_spend
        FROM sales
        GROUP BY customer_id
    ) AS averages
)
ORDER BY total_spend DESC;

-- 6. Advanced Extension summary: percentage of above-average spenders
SELECT
    COUNT(*) FILTER (WHERE customer_spend > avg_spend) AS above_avg_customers,
    COUNT(*) AS total_buying_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE customer_spend > avg_spend) / COUNT(*),
        1
    ) AS pct_above_avg,
    ROUND(AVG(avg_spend), 2) AS avg_customer_spend
FROM (
    SELECT
        customer_id,
        SUM(total_price) AS customer_spend,
        AVG(SUM(total_price)) OVER () AS avg_spend
    FROM sales
    GROUP BY customer_id
) t;