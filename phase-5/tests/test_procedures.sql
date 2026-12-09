-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: test_procedures.sql
-- PDB: FREEPDB1
-- Purpose: Test p_register_fighter, p_schedule_fight, p_process_fight_result

SET SERVEROUTPUT ON;
DECLARE
  v_fight NUMBER;
  v_result VARCHAR2(50) := 'win';
BEGIN
  p_schedule_fight(1, 'Test Opponent', 'LIGHTWEIGHT', 5000, SYSDATE + 7, v_fight);
  DBMS_OUTPUT.PUT_LINE('Scheduled: ' || v_fight);
  p_process_fight_result(v_fight, v_result);
  DBMS_OUTPUT.PUT_LINE('Final: ' || v_result);
  ROLLBACK;
END;
/
