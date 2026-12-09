-- Q9: Revenue trend by year --
-- Business question: Is enforcement growing or shrinking?
-- Finding: Tickets peaked in 2017 (2.25M), then fell 61% by 2021.
-- Finding: Avg fine rose from $69.95 to $74.49, partially offsetting volume drop.
-- NOTE: Data coverage ends in 2021.
-- 2022 shows only 2 tickets and 2023 is empty.
-- Those years are incomplete, not a real drop.
SELECT
  EXTRACT(YEAR FROM issue_date_clean) AS year,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_tickets
FROM public.parking_clean
WHERE issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY year
ORDER BY year;