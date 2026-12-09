-- Q3: Seasonality by month --
-- Business question: Which months have the most tickets?
SELECT
  EXTRACT(MONTH FROM issue_date_clean) AS month,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine
FROM public.parking_clean
WHERE issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY month
ORDER BY month;