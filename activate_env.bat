@echo off
cd /d "%~dp0"

if not exist ".venv\Scripts\activate.bat" (
    echo Virtual environment not found.
    echo Create it first with: py -3 -m venv .venv
    exit /b 1
)

call ".venv\Scripts\activate.bat"
echo.
echo Virtual environment activated in the project folder.
cmd /k
