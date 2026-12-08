# Toomas's Cleaning Report (Week 2)

- **Copies:** There are **5,116** duplicate rows in the `sales` table (leaving 10,118 real invoices out of 15,234 total rows), and because copies are not always identical, the original record is the row with the smallest `id`.
- **Missing values:** There are **380** customers without an email address (out of 3,150 total customers), which means Anna cannot send email campaigns to those 380 customers until their contact details are collected.
- **City spellings:** There are **54** raw city spellings in the `customers` table that represent only **12** real cities, so `INITCAP(TRIM(city))` must be used in reports to avoid splitting cities like Tallinn across multiple rows.
- **Wrong dates:** There are **50** rows in the `sales` table with impossible future dates after `2025-02-28`, which should not be deleted from the database but excluded from time-based reports using a `WHERE sale_date <= '2025-02-28'` filter.
