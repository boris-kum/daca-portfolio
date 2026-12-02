-- ==========================================
-- Toomas's Report Queries
-- ==========================================

-- Question: Query 1. How many duplicates are there?
SELECT COUNT(*) AS all_rows,
       COUNT(DISTINCT invoice_id) AS invoices,
       COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;

-- Question: Query 2. Are there any empty values?
SELECT COUNT(*) AS missing_customers
FROM sales
WHERE customer_id IS NULL;

-- Question: Query 3. What are the 10 largest sales?
SELECT sale_id, customer_id, total_price
FROM sales
ORDER BY total_price DESC
LIMIT 10;

-- Question: Query 4. How many sales are 0 euros or less?
SELECT COUNT(*) AS rows_zero_or_less,
       COUNT(DISTINCT invoice_id) AS invoices_zero_or_less
FROM sales
WHERE total_price <= 0;


-- ==========================================
-- "Try it yourself" Queries (U1 - U3)
-- ==========================================

-- Question: U1 step 5 — What is the smallest sale?
SELECT invoice_id, sale_date, total
FROM sales
ORDER BY total ASC
LIMIT 1;

-- Question: U2 step 6 — How many customers are in Tartu?
SELECT COUNT(*) AS tartu_customers
FROM customers
WHERE city = 'Tartu';

-- Question: U3 step 6 — How many products, categories, and missing retail prices are there?
SELECT COUNT(*) AS products,
       COUNT(DISTINCT category) AS categories,
       COUNT(*) - COUNT(retail_price) AS price_missing
FROM products;
