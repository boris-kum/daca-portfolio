# Week 1: SQL basics

## Summary
I discovered that the raw `sales` table contains 15,234 rows with major data quality issues, including 5,116 duplicate invoice rows, 1,487 rows missing a `customer_id`, and 305 rows with totals of €0 or less representing refunds. During this task, I set up the Supabase database, ran and verified all SQL queries myself, interpreted the results for Toomas's report, and used AI to double-check SQL syntax (`IS NULL`, `COUNT(DISTINCT ...)`) and organize my documentation.

## Week 10 Final Presentation Query
**Selected Query (Query 1 — Duplicate Invoice Detection):**
```sql
SELECT COUNT(*) AS all_rows,
       COUNT(DISTINCT invoice_id) AS invoices,
       COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;
```
**Why this one:** This query immediately reveals that 5,116 out of 15,234 rows are duplicate records, which is the most critical business finding because failing to deduplicate would falsely inflate UrbanStyle's reported sales volume and revenue.
