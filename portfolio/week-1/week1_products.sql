-- DACA Week 1 - Task Card C: Product Data Explorer (UrbanStyle Ltd)

-- 1. Total number of products
SELECT COUNT(*) AS product_count
FROM products;

-- 2. Preview first 10 rows and columns
SELECT *
FROM products
LIMIT 10;

-- 3. Unique product categories
SELECT DISTINCT category
FROM products;

-- 4. Most expensive and cheapest products (price range)
SELECT product_name, category, retail_price
FROM products
ORDER BY retail_price DESC
LIMIT 10;

SELECT product_name, category, retail_price
FROM products
ORDER BY retail_price ASC
LIMIT 10;

-- 5. Filter by a specific category (women's clothing)
SELECT *
FROM products
WHERE category = 'naiste_riided'
ORDER BY retail_price DESC;

-- 6. Check for missing (NULL) prices and categories
SELECT COUNT(*) - COUNT(retail_price) AS missing_prices,
       COUNT(*) - COUNT(category) AS missing_categories
FROM products;
