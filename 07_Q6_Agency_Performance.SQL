-- Q6: Agency Performance - TRUE version --
-- Business question: Which agency does the most work?
-- Finding: Agency codes were stored as TEXT, so '51' and '51.0'
-- were counted as two different agencies. Fixed by casting
-- agency to INTEGER before GROUP BY. Recovered 201,710 tickets.

-- Q6a - AUDIT: DIRTY version, to prove the problem (commented out)
-- SELECT agency, COUNT(*) ... GROUP BY agency
-- Result: 70 agencies, 51 and 51.0 appear separately

-- Q6b - FINAL: CLEAN version, this is the answer
SELECT
  CAST(CAST(agency AS NUMERIC) AS INTEGER) AS agency_clean,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine
FROM public.parking_clean
WHERE agency IS NOT NULL
  AND agency <> ''
  AND issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY agency_clean
ORDER BY total_tickets DESC;