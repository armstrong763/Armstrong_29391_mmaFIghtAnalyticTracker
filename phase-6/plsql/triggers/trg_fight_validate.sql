
BEGIN
    IF :NEW.FIGHT_DATE < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(-20101, 'Fight date cannot be in the past.');
    END IF;

    IF :NEW.PURSE_AMOUNT <= 0 THEN
        RAISE_APPLICATION_ERROR(-20102, 'Purse amount must be greater than 0.');

    END IF;
END;

