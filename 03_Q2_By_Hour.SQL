-- Q2: Citations by hour --
-- Business question: At what hour are most tickets written?
-- issue_time is stored as TEXT like '1230' = 12:30.
-- LPAD adds a 0 to the left if needed, so '930' becomes '0930'.
SELECT
  CAST(LEFT(LPAD(issue_time, 4, '0'), 2) AS INTEGER) AS hour,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue
FROM public.parking_clean
WHERE issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
  AND issue_time IS NOT NULL
  AND issue_time <> ''
GROUP BY hour
ORDER BY hour;
