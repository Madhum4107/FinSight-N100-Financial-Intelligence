import sqlite3
import pandas as pd
import streamlit as st

from src.dashboard.utils.paths import DB_PATH


@st.cache_data
def load_data(query):
    """Fetch data from the bundled SQLite database with Streamlit caching."""
    if not DB_PATH.is_file():
        st.error(f"Database file not found: {DB_PATH}")
        return pd.DataFrame()

    try:
        with sqlite3.connect(DB_PATH) as conn:
            return pd.read_sql_query(query, conn)
    except Exception as exc:
        st.error(f"Error fetching data: {exc}")
        return pd.DataFrame()


def get_table_names():
    """Return table names from the bundled SQLite database."""
    if not DB_PATH.is_file():
        raise FileNotFoundError(f"Database file not found: {DB_PATH}")

    with sqlite3.connect(DB_PATH) as conn:
        rows = conn.execute(
            "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name"
        ).fetchall()
    return [row[0] for row in rows]
