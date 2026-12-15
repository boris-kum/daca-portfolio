# Week 3 — SQL JOINs: Anna's Campaign Plan

## Summary for Anna
To maximize return on investment, Anna should focus her primary campaign on footwear (`jalanõusid`) in Tallinn, which is the store's highest-performing city-category segment and includes top spender Tiina Pärn (10,940.40 EUR). For customer acquisition, Anna has 599 registered accounts that have never made a purchase (520 with valid email addresses, led by 231 in Tallinn), though she should first merge the 150 duplicate accounts (`customer_id` 5001–5150) before sending welcome vouchers. Finally, Anna should review the 12 unsold products in the catalogue—led by 5 unsold accessories (`aksessuaarid`) such as *Kerge siidine nahkkindad* (219.83 EUR)—for clearance bundles or removal.

## AI Collaboration Note
The AI helped explain `INNER JOIN`, `LEFT JOIN`, and multi-table `GROUP BY` syntax and check edge cases like `NULL` handling and duplicate customer records, while I ran and verified every query in Supabase, adapted the unsold products query to group by category, and compiled the final workbook and GitHub portfolio files.

## Final Presentation Selection (Week 10)
* **Selected query:** Query 1 — Best customers with their category (`SELECT c.first_name || ' ' || c.last_name AS customer, p.category, COUNT(*) AS sales_count, SUM(s.total_price) AS total_sales ... LIMIT 20`).
* **Why I chose it:** It combines all three tables (`sales`, `customers`, and `products`) in a single business-ready query that directly connects customer identity, product category, order frequency, and revenue to guide marketing decisions.
