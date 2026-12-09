-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 02_p_schedule_fight.sql
-- PDB: FREEPDB1

CREATE OR REPLACE PROCEDURE p_schedule_fight(
    p_fighter_id     IN  FIGHT.FIGHTER_ID%TYPE,
    p_opponent_name  IN  FIGHT.OPPONENT_NAME%TYPE,
    p_weight_class   IN  FIGHT.WEIGHT_CLASS%TYPE,
    p_purse_amount   IN  FIGHT.PURSE_AMOUNT%TYPE,
    p_fight_date     IN  FIGHT.FIGHT_DATE%TYPE,
    p_fight_id       OUT FIGHT.FIGHT_ID%TYPE
) AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM FIGHTER WHERE FIGHTER_ID = p_fighter_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Fighter not found. Check FIGHTER_ID.');
    END IF;

    IF p_purse_amount IS NULL OR p_purse_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'Purse amount must be greater than 0.');
    END IF;

    IF p_opponent_name IS NULL OR TRIM(p_opponent_name) = '' THEN
        RAISE_APPLICATION_ERROR(-20013, 'Opponent name is required.');
    END IF;

    SELECT NVL(MAX(FIGHT_ID), 0) + 1 INTO p_fight_id
    FROM FIGHT;

    INSERT INTO FIGHT (FIGHT_ID, FIGHTER_ID, OPPONENT_NAME, WEIGHT_CLASS, PURSE_AMOUNT, STATUS, FIGHT_DATE)
    VALUES (p_fight_id, p_fighter_id, TRIM(p_opponent_name), TRIM(p_weight_class), p_purse_amount, 'PENDING', p_fight_date);

    DBMS_OUTPUT.PUT_LINE('Fight scheduled. ID = ' || p_fight_id);

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20014, 'Fight already exists.');
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20015, 'Invalid value entered.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099, 'Unexpected error: ' || SQLERRM);
END p_schedule_fight;
/
SHOW ERRORS
