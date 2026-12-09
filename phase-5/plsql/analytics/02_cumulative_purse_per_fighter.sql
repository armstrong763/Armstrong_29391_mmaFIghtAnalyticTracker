-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 02_cumulative_purse_per_fighter.sql
-- PDB: FREEPDB1
-- Business question: How do a fighter's earnings grow fight by fight?

SELECT FIGHTER_ID, FIGHT_ID, FIGHT_DATE, PURSE_AMOUNT,
       SUM(PURSE_AMOUNT) OVER (
         PARTITION BY FIGHTER_ID
         ORDER BY FIGHT_DATE
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS CUMULATIVE_PURSE
FROM FIGHT
ORDER BY FIGHTER_ID, FIGHT_DATE;
