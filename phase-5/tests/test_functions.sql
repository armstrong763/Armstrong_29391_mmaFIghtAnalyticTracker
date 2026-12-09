-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: test_functions.sql
-- PDB: FREEPDB1
-- Purpose: Test fn_fighter_win_rate and fn_total_purse_by_fighter

SET SERVEROUTPUT ON;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Win Rate Fighter 1: ' || fn_fighter_win_rate(1));
  DBMS_OUTPUT.PUT_LINE('Total Purse Fighter 1: ' || fn_total_purse_by_fighter(1));
END;
/
