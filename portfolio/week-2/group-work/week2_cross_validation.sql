-- Week 2 Group Work: Task Card D (Cross-Validation and Quality Control)
-- Author: Boris

-- 1. Orphan customers: sales referencing a non-existent customer_id (Result: 0)
SELECT COUNT(*) AS orphan_customers
FROM sales
WHERE customer_id IS NOT NULL
  AND customer_id NOT IN (
    SELECT customer_id FROM customers WHERE customer_id IS NOT NULL
  );

-- 2. Orphan products: sales referencing a non-existent product_id (Result: 0)
SELECT COUNT(*) AS orphan_products
FROM sales
WHERE product_id IS NOT NULL
  AND product_id NOT IN (
    SELECT product_id FROM products WHERE product_id IS NOT NULL
  );

-- 3. Dormant customers: customers who have never purchased (Result: 592)
SELECT COUNT(*) AS dormant_customers
FROM customers
WHERE customer_id IS NOT NULL
  AND customer_id NOT IN (
    SELECT customer_id FROM sales WHERE customer_id IS NOT NULL
  );

-- 4. Unsold products: products that have never been sold (Result: 12)
SELECT COUNT(*) AS unsold_products
FROM products
WHERE product_id IS NOT NULL
  AND product_id NOT IN (
    SELECT product_id FROM sales WHERE product_id IS NOT NULL
  );
