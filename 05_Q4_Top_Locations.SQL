-- Q4: Top 10 locations by tickets and revenue --
-- Business question: Which 10 addresses produce the most tickets?
SELECT
  location,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine
FROM public.parking_clean
WHERE location IS NOT NULL
  AND location <> ''
  AND issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY location
ORDER BY total_tickets DESC
LIMIT 20;