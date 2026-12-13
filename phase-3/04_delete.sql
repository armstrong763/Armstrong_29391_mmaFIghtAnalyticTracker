-- PHASE 3: DELETE Operations - MMA Fight Tracker
-- Armstrong - 29391

-- 1. Delete a specific fight
DELETE FROM FIGHTS WHERE FIGHT_ID = 101;

-- 2. Delete a fighter (and their fights first)
DELETE FROM FIGHTS WHERE FIGHTER_ID = 5;
DELETE FROM FIGHTERS WHERE FIGHTER_ID = 5;

-- 3. Delete all results for a fight
DELETE FROM RESULTS WHERE FIGHT_ID = 101;

-- 4. Safe Delete with Procedure (logs the delete)
CREATE OR REPLACE PROCEDURE DELETE_FIGHTER(p_fighter_id IN NUMBER) AS
BEGIN
  DELETE FROM FIGHTS WHERE FIGHTER_ID = p_fighter_id;
  DELETE FROM FIGHTERS WHERE FIGHTER_ID = p_fighter_id;
  COMMIT;
END;
/

-- 5. Test it
-- EXEC DELETE_FIGHTER(5);

COMMIT;
