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
