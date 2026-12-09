-- 00 - Data Quality Checks
-- Table: public.parking_cit - 13,077,724 rows, 22 columns, all TEXT in source

-- 1. Total rows
SELECT COUNT(*) AS total_rows FROM public.parking_cit;

-- 2. Date range (raw text)
SELECT MIN(issue_date) AS min_date, MAX(issue_date) AS max_date
FROM public.parking_cit;

-- 3. Null / empty checks in clean view
SELECT
  COUNT(*) AS total,
  COUNT(issue_date_clean) AS with_date,
  COUNT(fine_amount_clean) AS with_fine,
  COUNT(location) AS with_location
FROM public.parking_clean;