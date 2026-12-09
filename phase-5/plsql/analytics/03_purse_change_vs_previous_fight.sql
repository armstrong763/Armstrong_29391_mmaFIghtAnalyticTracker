-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 03_purse_change_vs_previous_fight.sql
-- PDB: FREEPDB1
-- Business question: Did a fighter's purse go up or down vs their previous fight?

SELECT FIGHTER_ID, FIGHT_ID, FIGHT_DATE, PURSE_AMOUNT,
       LAG(PURSE_AMOUNT) OVER (PARTITION BY FIGHTER_ID ORDER BY FIGHT_DATE) AS PREV_PURSE,
       PURSE_AMOUNT - LAG(PURSE_AMOUNT) OVER (PARTITION BY FIGHTER_ID ORDER BY FIGHT_DATE) AS PURSE_CHANGE
FROM FIGHT
ORDER BY FIGHTER_ID, FIGHT_DATE;
