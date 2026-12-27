import sqlite3

from src.dashboard.utils.paths import DB_PATH


def test_dashboard_database_path_resolves_to_project_database():
    assert DB_PATH.is_file()
    assert DB_PATH.name == "nifty100.db"


def test_bundled_database_integrity_and_core_company_data():
    with sqlite3.connect(DB_PATH) as conn:
        assert conn.execute("PRAGMA integrity_check").fetchone()[0] == "ok"
        assert conn.execute("SELECT COUNT(*) FROM companies").fetchone()[0] == 92
        assert conn.execute("SELECT COUNT(*) FROM sectors").fetchone()[0] == 92
