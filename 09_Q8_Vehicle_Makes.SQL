-- Q8: Vehicle makes --
-- Business question: What cars get the most tickets?
-- Finding: make is truncated to 4 chars in source (TOYT, HOND).
-- Cannot be fixed by CAST because letters are lost.
-- Fixed by manual mapping CASE WHEN (dictionary).
-- Finding: Top 4 makes = 43.5% of tickets, reflects population, not behavior.
-- Finding: Unknown make has highest avg fine ($79.85).

-- Q8a - AUDIT: DIRTY version with TOYT, HOND (commented out)
-- SELECT make, COUNT(*) ... GROUP BY make

-- Q8b - FINAL: CLEAN version with 【entity-Toyota¦canonical_name=Toyota】, 【entity-Honda¦canonical_name=Honda】
SELECT
  CASE
    WHEN make = 'TOYT' THEN 'Toyota'
    WHEN make = 'HOND' THEN 'Honda'
    WHEN make = 'Ford' THEN 'Ford'
    WHEN make = 'NISS' THEN 'Nissan'
    WHEN make = 'CHEV' THEN 'Chevrolet'
    WHEN make = 'DODG' THEN 'Dodge'
    WHEN make = 'Jeep' THEN 'Jeep'
    WHEN make = 'HYUN' THEN 'Hyundai'
    WHEN make = 'MERZ' THEN 'Mercedes'
    WHEN make = 'BMW'  THEN 'BMW'
    WHEN make = 'VOLK' THEN 'Volkswagen'
    WHEN make = 'LEXS' THEN 'Lexus'
    WHEN make = 'Audi' THEN 'Audi'
    WHEN make = 'MAZD' THEN 'Mazda'
    WHEN make = 'GMC'  THEN 'GMC'
    WHEN make = 'INFI' THEN 'Infiniti'
    WHEN make = 'CHRY' THEN 'Chrysler'
    WHEN make = 'SUBA' THEN 'Subaru'
    WHEN make = 'OTHR' THEN 'Other / Unknown'
    ELSE make
  END AS make_clean,
  COUNT(*) AS total_tickets,
  SUM(fine_amount_clean) AS total_revenue,
  ROUND(AVG(fine_amount_clean), 2) AS avg_fine,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_tickets
FROM public.parking_clean
WHERE make IS NOT NULL
  AND make <> ''
  AND issue_date_clean BETWEEN DATE '2015-01-01' AND DATE '2023-12-31'
GROUP BY make_clean
ORDER BY total_tickets DESC
LIMIT 20;