-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 4
-- File: 10_validation.sql
-- Final validation: counts, orphans, constraints

-- 1. Row counts
SELECT 'COACH' AS T, COUNT(*) AS C FROM COACH UNION ALL
SELECT 'FIGHTER', COUNT(*) FROM FIGHTER UNION ALL
SELECT 'FIGHT', COUNT(*) FROM FIGHT UNION ALL
SELECT 'FIGHT_PAYMENT', COUNT(*) FROM FIGHT_PAYMENT;

-- 2. Orphan check: fighters without coach (must be 0)
SELECT COUNT(*) AS ORPHAN_FIGHTERS FROM FIGHTER f
WHERE NOT EXISTS (SELECT 1 FROM COACH c WHERE c.COACH_ID = f.COACH_ID);

-- 3. Orphan check: fights without fighter (must be 0)
SELECT COUNT(*) AS ORPHAN_FIGHTS FROM FIGHT f
WHERE NOT EXISTS (SELECT 1 FROM FIGHTER ft WHERE ft.FIGHTER_ID = f.FIGHTER_ID);

-- 4. Orphan check: payments without fight (must be 0)
SELECT COUNT(*) AS ORPHAN_PAYMENTS FROM FIGHT_PAYMENT p
WHERE NOT EXISTS (SELECT 1 FROM FIGHT f WHERE f.FIGHT_ID = p.FIGHT_ID);

-- 5. Constraints enabled
SELECT CONSTRAINT_NAME, STATUS, VALIDATED FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN ('COACH','FIGHTER','FIGHT','FIGHT_PAYMENT');
