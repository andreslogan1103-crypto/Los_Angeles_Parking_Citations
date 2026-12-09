-- Q1: Top violations by revenue --
-- Business question: Which violations make the most money?
SELECT
  violation_description,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine,
  ROUND(100.0 * SUM(fine_amount_clean) / SUM(SUM(fine_amount_clean)) OVER (), 2) AS pct_of_revenue
FROM public.parking_clean
WHERE issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
  AND violation_description IS NOT NULL
  AND violation_description <> ''
GROUP BY violation_description
ORDER BY total_revenue DESC NULLS LAST
LIMIT 20;