# FinSight N100 — local setup and verification notes

## Windows setup

1. Install Python 3.10 (recommended by the original project) or a newer compatible Python version, and make sure the Python launcher (`py`) is available.
2. Extract the ZIP into a normal writable folder.
3. Double-click `SETUP_AND_RUN_DASHBOARD.bat`. It creates `.venv`, installs dependencies, and starts the dashboard. The first installation needs an internet connection.
4. Open the dashboard URL printed by Streamlit (normally http://localhost:8501).
5. Optional: in a second Command Prompt, run `RUN_API.bat`. API documentation is normally at http://127.0.0.1:8000/docs.

Manual setup:

```bat
py -3 -m venv .venv
.venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
streamlit run src/dashboard/app.py
```

## Database path fix

The original dashboard helper pointed to a machine-specific folder named `N100 FINANCIAL INTELLIGENCE PLATFORM`. It now resolves `nifty100.db` relative to the extracted project root, so it does not depend on the original developer's drive or folder names. The Windows activation script was also made project-folder-relative.

## Verification performed while preparing this package

- SQLite `PRAGMA integrity_check`: `ok`.
- Bundled database contains 92 companies, 92 sector records, and 5,520 stock-price rows.
- Python syntax parsing completed for all 68 Python source files.
- Maintained test suite: `python -m pytest -q` — 139 tests passed (137 existing tests plus 2 database-path/integrity smoke checks) after restricting pytest discovery to `tests/`.
- FastAPI app exposes 16 routes; API endpoint tests are included in the passing suite.

## Runtime limitation

The preparation environment did not have Streamlit installed and could not reach the package index, so the Streamlit dashboard could not be launched here. Install dependencies using the Windows launcher on your computer, then verify the dashboard visually. Do not describe the dashboard as runtime-verified until it has been opened locally.

## Source and attribution

This package retains the original FinSight N100 project README and attribution to Hashmil Muhammed. The original repository has no separate standard license file. This ZIP is intended for local study and portfolio review; obtain permission before republishing the original code or bundled datasets publicly. See `INTERNSHIP_PORTFOLIO_NOTES.md`.
