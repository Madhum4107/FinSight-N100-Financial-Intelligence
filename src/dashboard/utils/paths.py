"""Shared filesystem paths for the Streamlit dashboard."""

from pathlib import Path

# utils/ -> dashboard/ -> src/ -> project root
PROJECT_ROOT = Path(__file__).resolve().parents[3]
DB_PATH = PROJECT_ROOT / "nifty100.db"
