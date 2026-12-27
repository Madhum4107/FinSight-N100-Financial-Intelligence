@echo off
setlocal
cd /d "%~dp0"

echo ================================================
echo FinSight N100 - Setup and Dashboard Launcher
echo ================================================
echo.

REM Use the installed Python command. The Windows "py" launcher is not required.
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python was not found in PATH.
    echo Install Python 3.10 or newer and enable "Add Python to PATH".
    pause
    exit /b 1
)

python -c "import sys; raise SystemExit(0 if sys.version_info >= (3,10) else 1)"
if errorlevel 1 (
    echo ERROR: Python 3.10 or newer is required.
    python --version
    pause
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    echo Creating virtual environment with the installed Python...
    python -m venv .venv
    if errorlevel 1 (
        echo ERROR: Could not create .venv.
        echo Try: python -m ensurepip --upgrade
        pause
        exit /b 1
    )
)

call ".venv\Scripts\activate.bat"
if errorlevel 1 (
    echo ERROR: Could not activate the virtual environment.
    pause
    exit /b 1
)

echo.
echo Upgrading pip...
python -m pip install --upgrade pip
if errorlevel 1 goto install_failed

echo.
echo Installing project dependencies. This may take several minutes...
python -m pip install -r requirements.txt
if errorlevel 1 goto install_failed

echo.
echo Starting Streamlit dashboard...
python -m streamlit run src/dashboard/app.py
if errorlevel 1 goto run_failed
exit /b 0

:install_failed
echo.
echo ERROR: Dependency installation failed.
echo Please share the complete error shown above so it can be fixed.
pause
exit /b 1

:run_failed
echo.
echo ERROR: Dashboard could not start. Please share the error shown above.
pause
exit /b 1
