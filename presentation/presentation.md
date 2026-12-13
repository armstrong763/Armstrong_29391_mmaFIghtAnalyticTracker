# MMA Fight Analytic Tracker - Presentation
**Armstrong - 29391**

---

## Slide 1 - Title
MMA Fight Analytic Tracker
Oracle Database + PL/SQL + Streamlit Dashboard
Armstrong - 29391

## Slide 2 - Problem & Objective
Problem: MMA fight data is scattered, hard to analyze.
Objective: Store fighters, fights, results in Oracle and analyze win rate, KO rate by fighter & weight class.

## Slide 3 - Database Design
PDB: C_29391_ARMSTRONG_MMAFIGHT_DB
Tables: FIGHTERS, FIGHTS, RESULTS
FIGHTERS (1) -> (Many) FIGHTS

## Slide 4 - Pipeline
Sources -> Collection -> Cleaning -> Oracle PDB -> PL/SQL -> Security -> Analysis -> Dashboard
See: phase-3/pipeline-diagram.png

## Slide 5 - Tables & Data
FIGHTERS: id, name, weight_class, wins, losses
FIGHTS: id, fighter_id, opponent, date, result
RESULTS: method (KO / Decision / Submission)

## Slide 6 - PL/SQL
Procedures: Add fighter, Add fight
Functions: Calculate Win Rate, Calculate KO Rate
Triggers: Auto-update wins/losses

## Slide 7 - Security (KEY SLIDE)
Trigger blocks INSERT on blocked days.
Attempt is logged in AUDIT_LOG table.
Demo: Try blocked insert -> FAILS -> Audit log shows it.
Security works!

## Slide 8 - Innovation - Streamlit Dashboard
Live app: innovation/app.py
Features: Login, Total fighters/fights, Search fighter, Charts for KO rate, Win rate
Run: streamlit run innovation/app.py

## Slide 9 - Live Demo Results
Show dashboard live.
Show search fighter.
Show blocked insert fails.
Show audit log.

## Slide 10 - Conclusion
Done: Full pipeline, Oracle, PL/SQL, Security, Dashboard.
Future: Add live UFC API, Prediction model for winner.
Thank you - Questions?
