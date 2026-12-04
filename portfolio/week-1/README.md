# Week 1: SQL basics

## Summary
I discovered that the raw `sales` table contains 15,234 rows with major data quality issues, including 5,116 duplicate invoice rows, 1,487 rows missing a `customer_id`, and 305 rows with totals of €0 or less representing refunds. During this task, I set up the Supabase database, ran and verified all SQL queries myself, interpreted the results for Toomas's report, and used AI to double-check SQL syntax (`IS NULL`, `COUNT(DISTINCT ...)`) and organize my documentation.

## Week 10 Final Presentation Query
**Selected Query (Query 3 — Top 10 Largest Sales Check):**
```sql
SELECT sale_id, customer_id, total_price
FROM sales
ORDER BY total_price DESC
LIMIT 10;
```
**Why this one:** This query shows that UrbanStyle's largest sale of €2,170.40 (`sale_id` 2407) appears twice—once with `customer_id` 2073 and once with `NULL`—which proves why deduplicating and handling missing customer IDs is essential before reporting top orders.


## Group Work — Task Card C: Product Data Explorer (`products`)

**Role:** Role C — Product Data Explorer (UrbanStyle Ltd)  
**Team shared work:** [paste team link here]

### Summary
UrbanStyle's `products` table contains a total of **362 products** organized across **5 categories**: `jalanõud` (footwear), `naiste_riided` (women's clothing), `meeste_riided` (men's clothing), `laste_riided` (kids' clothing), and `aksessuaarid` (accessories). Retail prices across the catalog range from a minimum of **13.53 EUR** (`Vintage villane kangasvöö` in accessories) to a maximum of **434.08 EUR** (`Õhuline sünteetiline sporditossud` in footwear). Filtering specifically for `naiste_riided` returned **70 items** with prices reaching up to **351.33 EUR**. Data quality for these core fields is clean, with **0 missing retail prices** and **0 missing categories** across the entire table.

### My Contribution
I independently queried UrbanStyle's `products` table in Supabase to verify total catalog size, inspect table columns and sample records, list all unique product categories, identify the minimum and maximum retail prices, filter women's clothing items, and check for `NULL` values in prices and categories.
