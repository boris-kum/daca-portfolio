# Week 3 — SQL JOINs: Anna's Campaign Plan

## Summary for Anna
To maximize return on investment, Anna should focus her primary campaign on footwear (`jalanõusid`) in Tallinn, which is the store's highest-performing city-category segment and includes top spender Tiina Pärn (10,940.40 EUR). For customer acquisition, Anna has 599 registered accounts that have never made a purchase (520 with valid email addresses, led by 231 in Tallinn), though she should first merge the 150 duplicate accounts (`customer_id` 5001–5150) before sending welcome vouchers. Finally, Anna should review the 12 unsold products in the catalogue—led by 5 unsold accessories (`aksessuaarid`) such as *Kerge siidine nahkkindad* (219.83 EUR)—for clearance bundles or removal.

## AI Collaboration Note
The AI helped explain `INNER JOIN`, `LEFT JOIN`, and multi-table `GROUP BY` syntax and check edge cases like `NULL` handling and duplicate customer records, while I ran and verified every query in Supabase, adapted the unsold products query to group by category, and compiled the final workbook and GitHub portfolio files.

## Final Presentation Selection (Week 10)
* **Selected query:** Query 1 — Best customers with their category (`SELECT c.first_name || ' ' || c.last_name AS customer, p.category, COUNT(*) AS sales_count, SUM(s.total_price) AS total_sales ... LIMIT 20`).
* **Why I chose it:** It combines all three tables (`sales`, `customers`, and `products`) in a single business-ready query that directly connects customer identity, product category, order frequency, and revenue to guide marketing decisions.

## Group Work — Role A: Sales + Customers (`INNER JOIN`)

### Summary for Anna
Using `INNER JOIN` to combine `sales` and `customers`, we found that UrbanStyle's top individual spenders are **Tiina Pärn** (Tartu, **27,668.02** across 73 purchases), **Priit Rand** (Pärnu, **26,286.10** across 76 purchases), and **Kevin Org** (Tallinn, **23,467.13** across 78 purchases). By city, **Tallinn** leads total revenue by a wide margin (**1,006,252.88** from 1,007 customers), followed by **Tartu** (**523,286.64**) and **Pärnu** (**374,005.86**). Across loyalty tiers, unassigned (`NULL`) customers account for the largest total spend (**1,071,805.32** from 1,024 customers), while **silver** leads among assigned tiers (**593,470.07**), followed by **gold** (**533,601.64**) and **bronze** (**423,854.75**). Finally, our subquery shows that only **763 of 2,552 buying customers (29.9%)** spend above the customer average of **1,139.96**.

**Recommendation:** Focus marketing on converting high-value `NULL`-tier buyers into the loyalty program and introduce targeted VIP retention perks for the top ~30% of spenders who drive a disproportionate share of revenue.

* **Individual SQL artefact:** `individual/week3_role_a_sales_customers.sql`
* **Team shared output:** https://docs.google.com/presentation/d/1sSRWffqWnTC1wo932a9ECXT5MVsCIzG0WYMVsLj1UQ0/edit?slide=id.h600b3dc482f17b3_0_0#slide=id.h600b3dc482f17b3_0_0
