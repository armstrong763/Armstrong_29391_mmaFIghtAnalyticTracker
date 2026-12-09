-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 01_trg_fight_validate.sql
-- PDB: FREEPDB1

CREATE OR REPLACE TRIGGER trg_fight_validate
BEFORE INSERT OR UPDATE ON FIGHT
FOR EACH ROW
BEGIN
    IF :NEW.FIGHT_DATE < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(-20101, 'Fight date cannot be in the past.');
    END IF;

    IF :NEW.PURSE_AMOUNT <= 0 THEN
        RAISE_APPLICATION_ERROR(-20102, 'Purse amount must be greater than 0.');
    END IF;
END;
/
SHOW ERRORS
