# Week 2 — Data Cleaning with SQL

## Summary
During Week 2, I audited the UrbanStyle database and identified 5,116 duplicate sales rows, 380 customers missing email addresses, 54 inconsistent city spellings across 12 real cities, and 50 impossible future sales dates after February 28, 2025. I wrote and verified all SQL diagnostic and cleaning queries in Supabase myself, using an AI assistant to double-check syntax and structure my findings for Toomas's cleaning report.

## Final Presentation Pick (Week 10)
I chose the **50 impossible future sales dates (`sale_date > '2025-02-28'`)** for the final presentation because future-dated transactions distort monthly and quarterly revenue trends while illustrating why data analysts filter anomalies rather than deleting raw records.

---

## Group Work — UrbanStyle.ltd Cross-Validation & Bridge Carrier
* **Role:** Task Card D (Cross-Validation & Quality Control) & Department Bridge Carrier
* **SQL Script:** [`group-work/week2_cross_validation.sql`](./group-work/week2_cross_validation.sql)
* **Cross-Validation Findings:**
  * **Orphan customers:** `0` (All sales reference valid customers)
  * **Orphan products:** `0` (All sales reference valid products)
  * **Dormant customers:** `592` (Customers with zero purchases)
  * **Unsold products:** `12` (Catalog items with zero sales)
* **Department Bridge:** Shared our team's `sales` deduplication metric (`15,234` rows → `10,118` unique invoices; `5,116` duplicate rows removed) in the cohort Department Bridge thread.



* **Team Presentation (Week 2):** [DACA_Week2_SLIDES](https://docs.google.com/presentation/d/1uFrB0dymqR9DfzJX6Y8yorfE4sMQ90ROgJ_7Tgr3CVA/edit?usp=sharing)
