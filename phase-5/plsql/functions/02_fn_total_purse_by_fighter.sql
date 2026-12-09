-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 02_fn_total_purse_by_fighter.sql
-- PDB: FREEPDB1

CREATE OR REPLACE FUNCTION fn_total_purse_by_fighter(
    p_fighter_id IN FIGHT.FIGHTER_ID%TYPE
) RETURN NUMBER AS
    v_total NUMBER := 0;
BEGIN
    SELECT NVL(SUM(PURSE_AMOUNT), 0) INTO v_total
    FROM FIGHT WHERE FIGHTER_ID = p_fighter_id;

    RETURN v_total;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099, 'Unexpected error: ' || SQLERRM);
END fn_total_purse_by_fighter;
/
SHOW ERRORS
