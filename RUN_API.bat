@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\activate.bat" (
    echo Run SETUP_AND_RUN_DASHBOARD.bat once to install dependencies first.
    pause
    exit /b 1
)
call ".venv\Scripts\activate.bat"
python -m uvicorn src.api.main:app --host 127.0.0.1 --port 8000 --reload
