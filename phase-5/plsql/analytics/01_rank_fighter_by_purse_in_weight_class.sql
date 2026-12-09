-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: 01_rank_fighter_by_purse_in_weight_class.sql
-- PDB: FREEPDB1
-- Business question: Who earns the most in each weight class?

SELECT WEIGHT_CLASS, FIGHTER_ID,
       SUM(PURSE_AMOUNT) AS TOTAL_PURSE,
       RANK() OVER (PARTITION BY WEIGHT_CLASS ORDER BY SUM(PURSE_AMOUNT) DESC) AS PURSE_RANK
FROM FIGHT
GROUP BY WEIGHT_CLASS, FIGHTER_ID
ORDER BY WEIGHT_CLASS, PURSE_RANK;
