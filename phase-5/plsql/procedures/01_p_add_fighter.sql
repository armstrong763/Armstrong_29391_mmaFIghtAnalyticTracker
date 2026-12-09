-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 01_p_add_fighter.sql
-- PDB: FREEPDB1

CREATE OR REPLACE PROCEDURE p_add_fighter(
    p_full_name    IN  FIGHTER.FULL_NAME%TYPE,
    p_national_id  IN  FIGHTER.NATIONAL_ID%TYPE,
    p_phone        IN  FIGHTER.PHONE%TYPE,
    p_coach_id     IN  FIGHTER.COACH_ID%TYPE,
    p_fighter_id   OUT FIGHTER.FIGHTER_ID%TYPE
) AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM COACH WHERE COACH_ID = p_coach_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Coach not found. Check COACH_ID.');
    END IF;

    IF p_full_name IS NULL OR TRIM(p_full_name) = '' THEN
        RAISE_APPLICATION_ERROR(-20002, 'Full name is required.');
    END IF;

    SELECT NVL(MAX(FIGHTER_ID), 0) + 1 INTO p_fighter_id
    FROM FIGHTER;

    INSERT INTO FIGHTER (FIGHTER_ID, FULL_NAME, NATIONAL_ID, PHONE, COACH_ID)
    VALUES (p_fighter_id, TRIM(p_full_name), TRIM(p_national_id), TRIM(p_phone), p_coach_id);

    DBMS_OUTPUT.PUT_LINE('Fighter added. ID = ' || p_fighter_id);

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20003, 'National ID already exists. Fighter not added.');
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20004, 'Invalid value entered. Check name / phone length.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099, 'Unexpected error: ' || SQLERRM);
END p_add_fighter;
/
SHOW ERRORS
