-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 4
-- File: 09_cascade_tests.sql
-- Cascade / Delete behaviour: FK without ON DELETE CASCADE = delete blocked

-- Try to delete a COACH who still has fighters
-- DELETE FROM COACH WHERE COACH_ID = 1;
-- Expected: ORA-02292 child record found - delete BLOCKED (safe)

-- Try to delete a FIGHTER who still has fights
-- DELETE FROM FIGHTER WHERE FIGHTER_ID = 1;
-- Expected: ORA-02292 child record found - delete BLOCKED (safe)

-- Try to delete a FIGHT who still has payments
-- DELETE FROM FIGHT WHERE FIGHT_ID = 1;
-- Expected: ORA-02292 child record found - delete BLOCKED (safe)

-- Safe delete: delete payment first, then fight
-- DELETE FROM FIGHT_PAYMENT WHERE FIGHT_ID = 31;
-- DELETE FROM FIGHT WHERE FIGHT_ID = 31;
-- ROLLBACK; -- undo test delete, keep data intact
