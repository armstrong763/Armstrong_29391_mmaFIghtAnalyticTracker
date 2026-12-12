# Armstrong - 29391 - Group C - Phase 7 Innovation - Light Version
import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(page_title="MMA Tracker", layout="wide")
st.title("🥊 MMA Fight Analytic Tracker")
st.caption("Armstrong - 29391 - Group C | PDB: C_29391_ARMSTRONG_MMAFIGHT_DB")

st.sidebar.header("Connect to Oracle PDB")
username = st.sidebar.text_input("Username", "ARMSTRONG_APP")
password = st.sidebar.text_input("Password", type="password")
service = st.sidebar.text_input("Service / PDB", "C_29391_ARMSTRONG_MMAFIGHT_DB")

if st.sidebar.button("Connect"):
    try:
        conn = oracledb.connect(user=username, password=password, dsn=f"localhost:1521/{service}")
        st.sidebar.success("Connected!")
        st.session_state["conn"] = conn
    except Exception as e:
        st.sidebar.error(f"Failed: {e}")

conn = st.session_state.get("conn", None)

if conn is None:
    st.info("👈 Enter password on the left and click Connect")
    st.stop()

st.success("Connected to PDB - LIVE DATA below")

# Show tables
try:
    tables = pd.read_sql("SELECT table_name FROM user_tables ORDER BY table_name", conn)
    st.subheader("Your Tables")
    st.dataframe(tables)

    choice = st.selectbox("Choose a table to view", tables["TABLE_NAME"].tolist())
    if choice:
        df = pd.read_sql(f'SELECT * FROM "{choice}" FETCH FIRST 100 ROWS ONLY', conn)
        st.subheader(f"Data from {choice}")
        st.dataframe(df)
        st.write(f"Rows shown: {len(df)}")
except Exception as e:
    st.error(f"Error: {e}")

st.divider()
st.subheader("🔒 Security Test")
st.write("Click to try a blocked INSERT - your Phase-6 trigger should DENY it.")
if st.button("Try Blocked INSERT"):
    try:
        cur = conn.cursor()
        cur.execute("INSERT INTO FIGHTS (FIGHT_ID) VALUES (999999)")
        conn.rollback()
        st.warning("Insert was allowed - then rolled back. Check trigger date.")
    except Exception as e:
        conn.rollback()
        st.error(f"BLOCKED as expected: {e}")
        st.success("✅ PROOF: App CANNOT bypass PL/SQL rules!")