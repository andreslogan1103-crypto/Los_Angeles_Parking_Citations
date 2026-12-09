-- Q5: Violation mix for 1301 ELECTRIC AVE vs 2800 E OBSERVATORY --
-- Business question: Do different locations have different problems?
-- Finding: 1301 ELECTRIC AVE = Meter problem.
-- Finding: 2800 E OBSERVATORY = Prohibited parking problem.
-- Finding: violation_description sometimes contains a code, not a description
-- (example: description = '22514'). That is pollution, kept as evidence.
SELECT
  location,
  violation_description,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine
FROM public.parking_clean
WHERE location IN ('1301 ELECTRIC AVE', '2800 E OBSERVATORY')
  AND issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY location, violation_description
ORDER BY location, total_tickets DESC;