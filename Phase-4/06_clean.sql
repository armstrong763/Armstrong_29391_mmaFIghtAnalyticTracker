-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 4
-- File: 06_clean.sql
-- Cleaning: TRIM, UPPER, phone format, dedupe, date conversion

-- 1. TRIM spaces + UPPER names
UPDATE STG_FIGHTER_RAW
SET FULL_NAME = UPPER(TRIM(FULL_NAME));

-- 2. Fix phone: remove dashes/spaces, keep digits only
UPDATE STG_FIGHTER_RAW
SET PHONE = REPLACE(REPLACE(REPLACE(PHONE, '-', ''), ' ', ''), '+', '');

-- 3. Remove duplicates (keep lowest RAW_ID per NATIONAL_ID)
DELETE FROM STG_FIGHTER_RAW
WHERE RAW_ID NOT IN (
  SELECT MIN(RAW_ID) FROM STG_FIGHTER_RAW GROUP BY NATIONAL_ID
);

-- Verify cleaned data
SELECT * FROM STG_FIGHTER_RAW;
-- Expected: 2 rows, names UPPER, phones without dashes, no duplicate
COMMIT;
