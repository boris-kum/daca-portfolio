-- =========================================================
-- N3 · SQL JOINs — Anna's Campaign Plan & Unit Exercises
-- =========================================================

-- Question: Who are the top 20 customers by total spending in a single product category?
SELECT c.first_name || ' ' || c.last_name AS customer,
       p.category AS category,
       COUNT(*) AS sales_count,
       SUM(s.total_price) AS total_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, p.category
ORDER BY total_sales DESC, customer, category
LIMIT 20;
-- Conclusion: Footwear (jalanõusid) is the highest-revenue category among top buyers, led by Tiina Pärn with 10,940.40 EUR, making VIP footwear offers ideal for retention.

-- Question: How many registered customers have never made a purchase in each city?
SELECT c.city AS city,
       COUNT(*) AS never_bought_customers
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER BY never_bought_customers DESC, city;
-- Conclusion: Tallinn has the highest number of inactive registered accounts (231 of 599), making it the top city for a first-order welcome campaign after deduplicating the 150 duplicate records.

-- Question: How many products in each category have never been sold?
SELECT p.category AS category,
       COUNT(*) AS unsold_products
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL
GROUP BY p.category
ORDER BY unsold_products DESC, category;
-- Conclusion: Twelve catalogue items have zero sales across all five categories, led by accessories (aksessuaarid) with 5 unsold items, identifying dead stock that Anna can clear out or remove.

-- =========================================================
-- Try It Yourself Queries (U1, U2, U3 Step 7)
-- =========================================================

-- Question: How many sales were made in Tallinn? (U1 Step 7)
SELECT COUNT(*) AS tallinn_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
WHERE c.city = 'Tallinn';
-- Conclusion: Registered customers in Tallinn generated 1,764 sales, confirming Tallinn as the store's largest single city market.

-- Question: How many customers who have never bought have an email address on file? (U2 Step 7)
SELECT COUNT(*) AS never_bought_with_email
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
  AND c.email IS NOT NULL;
-- Conclusion: Out of 599 non-buying customer records, 520 have a valid email address and can be reached directly by an email campaign.

-- Question: How many footwear (jalanõusid) sales were made among customers in Pärnu? (U3 Step 7)
SELECT COUNT(*) AS rows
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
WHERE c.city = 'Pärnu'
  AND p.category = 'jalanõusid';
-- Conclusion: Customers in Pärnu purchased footwear 243 times, showing steady regional demand outside Tallinn.
