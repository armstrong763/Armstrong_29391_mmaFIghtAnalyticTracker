-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 01_fn_fighter_win_rate.sql
-- PDB: FREEPDB1

CREATE OR REPLACE FUNCTION fn_fighter_win_rate(
    p_fighter_id IN FIGHT.FIGHTER_ID%TYPE
) RETURN NUMBER AS
    v_total NUMBER := 0;
    v_wins  NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_total
    FROM FIGHT WHERE FIGHTER_ID = p_fighter_id;

    IF v_total = 0 THEN
        RETURN 0;
    END IF;

    SELECT COUNT(*) INTO v_wins
    FROM FIGHT WHERE FIGHTER_ID = p_fighter_id AND STATUS = 'WON';

    RETURN ROUND((v_wins / v_total) * 100, 2);
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099, 'Unexpected error: ' || SQLERRM);
END fn_fighter_win_rate;
/
SHOW ERRORS
