# MMA Fight Analytic Tracker

**Student:** Armstrong - 29391
**Database:** Oracle PDB - mma_pdb

## What it does
Tracks MMA fighters, fights, and results. Calculates win rate, KO rate, and fight history by fighter and weight class.

## Features
- Fighters, Fights, Results tables in Oracle
- PL/SQL Triggers, Procedures, Functions
- Security Trigger blocks inserts on blocked days + Audit Log
- Streamlit Dashboard (Innovation) - live charts, search, stats

## Project Structure
- phase-1 to phase-3: Design + Pipeline Diagram
- phase-4: SQL Load
- phase-5: PL/SQL
- phase-6: Security + Triggers
- innovation/: Streamlit Dashboard app.py

## How to run Innovation
pip install -r innovation/requirements.txt
streamlit run innovation/app.py

## Pipeline
See phase-3/pipeline-diagram.png
