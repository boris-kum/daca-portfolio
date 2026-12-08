# Week 2 — Data Cleaning with SQL

## Summary
During Week 2, I audited the UrbanStyle database and identified 5,116 duplicate sales rows, 380 customers missing email addresses, 54 inconsistent city spellings across 12 real cities, and 50 impossible future sales dates after February 28, 2025. I wrote and verified all SQL diagnostic and cleaning queries in Supabase myself, using an AI assistant to double-check syntax and structure my findings for Toomas's cleaning report.

## Final Presentation Pick (Week 10)
I chose the **50 impossible future sales dates (`sale_date > '2025-02-28'`)** for the final presentation because future-dated transactions distort monthly and quarterly revenue trends while illustrating why data analysts filter anomalies rather than deleting raw records.
