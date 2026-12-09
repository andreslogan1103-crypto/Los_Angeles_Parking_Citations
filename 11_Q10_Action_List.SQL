-- Q10: Where should the city act FIRST? --
-- Business question: If the city has money for only 3 actions, where to put them?
-- Finding: 9 of top 10 combos are METER EXP. Fix meters on top streets first.
-- Finding: Top combo is only 0.34% of revenue, revenue is spread out.

-- Q10a - AUDIT: First version without NULLS LAST (commented out)
-- Result: Top 10 were all NULL revenue, 1 ticket each.
-- Lesson: In PostgreSQL, ORDER BY DESC puts NULL first.

-- Q10b - FINAL: Fixed version with NULLS LAST + HAVING > 100
SELECT
  location,
  violation_description,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine,
  ROUND(100.0 * SUM(fine_amount_clean) / SUM(SUM(fine_amount_clean)) OVER (), 2) AS pct_of_revenue
FROM public.parking_clean
WHERE location IS NOT NULL
  AND location <> ''
  AND violation_description IS NOT NULL
  AND violation_description <> ''
  AND fine_amount_clean IS NOT NULL
  AND issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY location, violation_description
HAVING COUNT(*) > 100
ORDER BY total_revenue DESC NULLS LAST
LIMIT 20;