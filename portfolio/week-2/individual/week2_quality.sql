-- Week 2 Data Quality Check: UrbanStyle Dataset
SELECT
  (SELECT COUNT(*) FROM sales) - (SELECT COUNT(DISTINCT invoice_id) FROM sales) AS copies,
  (SELECT COUNT(*) FROM customers WHERE email IS NULL) AS missing_emails,
  (SELECT COUNT(*) FROM sales WHERE sale_date > '2025-02-28') AS wrong_dates;
