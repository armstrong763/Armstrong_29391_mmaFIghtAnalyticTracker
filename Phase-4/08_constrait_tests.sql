-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 4
-- File: 08_constraint_tests.sql
-- Each INSERT below MUST FAIL - proving constraints work.
-- Run one by one, screenshot the error.

-- 1. PK violation: duplicate FIGHTER_ID = 1
-- INSERT INTO FIGHTER VALUES (1, 'Test', '9999999999999999', '0780000000', SYSDATE, 1);
-- Expected: ORA-00001 unique constraint violated

-- 2. FK violation: COACH_ID 999 does not exist
-- INSERT INTO FIGHTER VALUES (999, 'Test', '9999999999999998', '0780000000', SYSDATE, 999);
-- Expected: ORA-02291 parent key not found

-- 3. CHECK violation: STATUS not in list
-- INSERT INTO FIGHT VALUES (999, 1, 'Opp', 'Lightweight', 1000, 'INVALID', SYSDATE);
-- Expected: ORA-02290 check constraint violated

-- 4. CHECK violation: PURSE_AMOUNT must be > 0
-- INSERT INTO FIGHT VALUES (998, 1, 'Opp', 'Lightweight', -100, 'WON', SYSDATE);
-- Expected: ORA-02290 check constraint violated

-- 5. UNIQUE violation: duplicate NATIONAL_ID
-- INSERT INTO FIGHTER VALUES (998, 'Test2', '1199000000000001', '0780000000', SYSDATE, 1);
-- Expected: ORA-00001 unique constraint violated (NATIONAL_ID)
