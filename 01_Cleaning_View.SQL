-- 01 - Cleaning View
-- Rule: Never touch parking_cit. All cleaning lives in this VIEW.
-- Finding: CREATE OR REPLACE VIEW cannot change columns.
-- If you change columns, use DROP VIEW + CREATE VIEW.

DROP VIEW IF EXISTS public.parking_clean;

CREATE VIEW public.parking_clean AS
SELECT
  ticket_number,
  CASE
    WHEN issue_date IS NULL OR issue_date = '' THEN NULL
    ELSE CAST(LEFT(issue_date, 10) AS DATE)
  END AS issue_date_clean,
  issue_time,
  violation_code,
  violation_description,
  NULLIF(fine_amount, '')::NUMERIC AS fine_amount_clean,
  location,
  NULLIF(NULLIF(latitude, ''), '99999')::NUMERIC AS latitude_clean,
  NULLIF(NULLIF(longitude, ''), '99999')::NUMERIC AS longitude_clean,
  agency,
  make,
  body_style,
  color,
  meter_id,
  route
FROM public.parking_cit;