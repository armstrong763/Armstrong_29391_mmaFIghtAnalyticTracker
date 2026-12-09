-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 03_p_process_fight_result.sql
-- PDB: FREEPDB1

CREATE OR REPLACE PROCEDURE p_process_fight_result(
    p_fight_id IN     FIGHT.FIGHT_ID%TYPE,
    p_result   IN OUT VARCHAR2
) AS
    v_status FIGHT.STATUS%TYPE;
BEGIN
    SELECT STATUS INTO v_status
    FROM FIGHT WHERE FIGHT_ID = p_fight_id;

    IF v_status <> 'PENDING' THEN
        RAISE_APPLICATION_ERROR(-20021, 'Fight is already processed. Status = ' || v_status);
    END IF;

    p_result := UPPER(TRIM(p_result));

    IF p_result NOT IN ('WIN', 'LOSS', 'DRAW') THEN
        RAISE_APPLICATION_ERROR(-20022, 'Result must be WIN, LOSS or DRAW.');
    END IF;

    IF p_result = 'WIN' THEN
        p_result := 'WON';
    ELSIF p_result = 'LOSS' THEN
        p_result := 'LOST';
    END IF;

    UPDATE FIGHT
    SET STATUS = p_result
    WHERE FIGHT_ID = p_fight_id;

    DBMS_OUTPUT.PUT_LINE('Fight ' || p_fight_id || ' processed: ' || p_result);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20023, 'Fight not found. Check FIGHT_ID.');
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20024, 'Invalid value entered.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099, 'Unexpected error: ' || SQLERRM);
END p_process_fight_result;
/
SHOW ERRORS
