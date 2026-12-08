# mmafightAnalyticTracker - Phase 4

**Name:** Nzabarinda Ishimwe Armstrong
**ID:** 29391 | **Group:** C
**PDB:** FREEPDB1

## Tables Loaded
| Table | Rows |
| --- | --- |
| COACH | 3 |
| FIGHTER | 120 |
| FIGHT | 120 |
| FIGHT_PAYMENT | 31 |

## What Was Done
- Tables created with PK, FK, UNIQUE, CHECK, NOT NULL
- All constraints ENABLED and VALIDATED
- 4 Indexes: IDX_FIGHTER_COACH, IDX_FIGHT_FIGHTER, IDX_FIGHT_STATUS, IDX_PAYMENT_FIGHT
- 4 Views: VW_FIGHTER_COACH, VW_FIGHT_SUMMARY, VW_FIGHTER_EARNINGS, VW_PENDING_FIGHTS (with CHECK OPTION)
- Staging table STG_FIGHTER_RAW + Cleaning (TRIM, UPPER, phone fix, dedupe)
- Load 100+ rows
- Constraint tests: PK, FK, CHECK, UNIQUE - all correctly rejected bad data
- Cascade tests: DELETE blocked by FK (ORA-02292) - data safe
- Validation: Orphan fighters = 0, orphan fights = 0, orphan payments = 0
- Test queries: JOIN, GROUP BY, Subquery - all working

## Files
- 01_create_tables.sql - Tables
- 02_constraints.sql - Constraint verification
- 03_indexes.sql - Indexes
- 04_views.sql - Views
- 05_staging_load.sql - Staging + raw data
- 06_clean.sql - Cleaning
- 07_load_tables.sql - Load 100+ rows
- 08_constraint_tests.sql - Constraint violation tests
- 09_cascade_tests.sql - Cascade / delete tests
- 10_validation.sql - Final validation
- test_queries.sql - JOIN / GROUP BY / Subquery

## Screenshots
See `screenshots/` folder for proof of all runs.
