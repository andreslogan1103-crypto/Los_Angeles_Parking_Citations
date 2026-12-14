# Los Angeles Parking Citations — Data Analysis with PostgreSQL

Analysis of 13,077,724 parking citations in Los Angeles (2015–2023) using PostgreSQL. The goal is not just to count tickets, but to answer executive questions: where does the money come from, where should the city act first, and what is wrong with the data.

## What I did

1. Loaded 13M rows into PostgreSQL table `public.parking_cit` (all columns TEXT in source).
2. Built a cleaning view `public.parking_clean`. Original table was never modified.
3. Ran 10 executive questions (Q1–Q10) with SQL: GROUP BY, CTE logic, window functions, CASE WHEN mappings.
4. Documented every data quality problem instead of silently deleting it.

## How to run

1. Load the CSV into `public.parking_cit`.
2. Run `00_data_quality_checks.sql`.
3. Run `01_cleaning_view.sql` to create `public.parking_clean`.
4. Run `02_...` to `11_...` in order. Each file is one question.

## Key findings

**Q1 – Top violations:** METER EXP. is the top violation by revenue.
**Q2 – By hour:** Tickets concentrate in daytime working hours.
**Q3 – Seasonality:** Summer months have more tickets than winter.
**Q4 – Top locations:** A few addresses produce most tickets.
**Q5 – Location mix:** 1301 ELECTRIC AVE = Meter problem (11,721 METER EXP). 2800 E OBSERVATORY = Prohibited parking problem. Different locations need different fixes.
**Q6 – Agency:** Top 5 agencies do ~96% of work. Agency codes were split as TEXT: 51 vs 51.0. After merging by CAST to INTEGER, recovered 201,710 hidden tickets.
**Q7 – Meter vs No Meter:** 78% of revenue comes from No Meter violations ($720M vs $199M). Meter alone misses most of the problem. Avg fine: No Meter $73.21 vs Meter $63.94.
**Q8 – Vehicles:** Top 4 makes (【entity-Toyota¦canonical_name=Toyota】, 【entity-Honda¦canonical_name=Honda】, 【entity-Ford¦canonical_name=Ford】, 【entity-Nissan¦canonical_name=Nissan】) = 43.5% of tickets, reflects population, not behavior. Make was truncated to 4 chars in source (TOYT, HOND) – fixed with CASE WHEN mapping. Unknown make has highest avg fine ($79.85).
**Q9 – Trend:** Tickets peaked in 2017 (2.25M), then fell 61% by 2021, accelerated by COVID in 2020. Avg fine rose from $69.95 to $74.49. Data ends in 2021 – 2022 shows only 2 tickets, incomplete, excluded.
**Q10 – Action list:** 9 of top 10 location + violation combos are METER EXP. Top combo: 1301 ELECTRIC AVE + METER EXP, $738,423. Fix meters on top streets first.

## Data quality findings (the most important part)

1. **Agency duplicates:** `51` vs `51.0`, `56` vs `56.0` – same agency split because column was TEXT. Fixed with CAST to INTEGER.
2. **Make truncation:** `TOYT`, `HOND`, `CHEV` – only 4 letters saved. Fixed with CASE WHEN dictionary.
3. **Codes inside description:** `violation_description` sometimes contains a code like `22514`, not a description.
4. **NULL ordering:** In PostgreSQL, `ORDER BY ... DESC` puts NULL first. Must use `NULLS LAST` when ordering by revenue.
5. **Date coverage:** Data ends in 2021. 2022–2023 are incomplete.
6. **View rule:** `CREATE OR REPLACE VIEW` cannot change column names/order. Must use `DROP VIEW + CREATE VIEW`.

## Files

- `00_data_quality_checks.sql` – Row counts, date range, null checks
- `01_cleaning_view.sql` – DROP + CREATE `parking_clean`
- `02_q01_top_violations.sql` to `11_q10_action_list.sql` – Q1 to Q10
- For Q6, Q8, Q10: file keeps both versions – audit version commented out, final version runs.

## Tools

PostgreSQL, DBeaver, VS Code, Power BI (dashboard – next step)

## What I learned

- Cleaning format is not the same as cleaning meaning.
- Never silently delete dirty data – show it, document it.
- `CAST`, `CASE WHEN`, window functions `SUM() OVER ()`, `NULLS LAST`, `HAVING` are the tools for real analysis.


this project was working by
Camilo Andres Delgado Galvis 
Data Analiyst

## author 
Camilo Andres Delgado Galvis
Data Analyst / Quality analyst


