-- Nzabarinda Ishimwe Armstrong | ID: 29391 | Group C
-- Project: mmafightAnalyticTracker | Phase 5
-- File: test_triggers_and_package.sql
-- PDB: FREEPDB1
-- Purpose: Test triggers (via INSERT/UPDATE) + package wrapper

SET SERVEROUTPUT ON;
DECLARE
  v_fight NUMBER;
  v_result VARCHAR2(50) := 'win';
BEGIN
  -- Package test (also fires trg_audit_fight_insert + trg_after_fight_update)
  pkg_mma_management.schedule_fight(1, 'Package Test', 'LIGHTWEIGHT', 6000, SYSDATE + 7, v_fight);
  pkg_mma_management.process_fight_result(v_fight, v_result);
  DBMS_OUTPUT.PUT_LINE('Package Final: ' || v_result);
  DBMS_OUTPUT.PUT_LINE('Win Rate: ' || pkg_mma_management.fighter_win_rate(1));
  DBMS_OUTPUT.PUT_LINE('Total Purse: ' || pkg_mma_management.total_purse(1));
  ROLLBACK;
END;
/
