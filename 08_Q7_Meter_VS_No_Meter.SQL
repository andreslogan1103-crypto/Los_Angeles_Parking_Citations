-- Q7: Meter vs No Meter --
-- Business question: Where does the money really come from?
-- Finding: 78% of revenue comes from No Meter violations.
-- Meter alone would miss most of the problem.
SELECT
  CASE
    WHEN meter_id IS NULL OR meter_id = '' THEN 'No Meter'
    ELSE 'Meter'
  END AS meter_status,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_tickets
FROM public.parking_clean
WHERE issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY meter_status
ORDER BY total_tickets DESC;