
PACKAGE BODY pkg_mma_management AS
PACKAGE pkg_mma_management AS
    PROCEDURE schedule_fight(
    PROCEDURE schedule_fight(
        p_fighter_id IN FIGHT.FIGHTER_ID%TYPE,
        p_fighter_id IN FIGHT.FIGHTER_ID%TYPE,
        p_opponent   IN FIGHT.OPPONENT_NAME%TYPE,
        p_opponent   IN FIGHT.OPPONENT_NAME%TYPE,
        p_weight_class IN FIGHT.WEIGHT_CLASS%TYPE,
        p_weight_class IN FIGHT.WEIGHT_CLASS%TYPE,
        p_purse      IN FIGHT.PURSE_AMOUNT%TYPE,
        p_purse      IN FIGHT.PURSE_AMOUNT%TYPE,
        p_fight_date IN FIGHT.FIGHT_DATE%TYPE,
        p_fight_date IN FIGHT.FIGHT_DATE%TYPE,
        p_fight_id   OUT FIGHT.FIGHT_ID%TYPE);
        p_fight_id   OUT FIGHT.FIGHT_ID%TYPE) IS
    BEGIN
    PROCEDURE process_fight_result(
        p_schedule_fight(p_fighter_id, p_opponent, p_weight_class, p_purse, p_fight_date, p_fight_id);
        p_fight_id IN FIGHT.FIGHT_ID%TYPE,
    END schedule_fight;
        p_result   IN OUT VARCHAR2);
    FUNCTION fighter_win_rate(p_fighter_id IN FIGHT.FIGHTER_ID%TYPE) RETURN NUMBER;

    FUNCTION total_purse(p_fighter_id IN FIGHT.FIGHTER_ID%TYPE) RETURN NUMBER;
    PROCEDURE process_fight_result(
END pkg_mma_management;
        p_fight_id IN FIGHT.FIGHT_ID%TYPE,
        p_result   IN OUT VARCHAR2) IS
    BEGIN
        p_process_fight_result(p_fight_id, p_result);
    END process_fight_result;

    FUNCTION fighter_win_rate(p_fighter_id IN FIGHT.FIGHTER_ID%TYPE) RETURN NUMBER IS
    BEGIN
        RETURN fn_fighter_win_rate(p_fighter_id);
    END fighter_win_rate;

    FUNCTION total_purse(p_fighter_id IN FIGHT.FIGHTER_ID%TYPE) RETURN NUMBER IS
    BEGIN
        RETURN fn_total_purse_by_fighter(p_fighter_id);
    END total_purse;
END pkg_mma_management;

43 rows selected. 

