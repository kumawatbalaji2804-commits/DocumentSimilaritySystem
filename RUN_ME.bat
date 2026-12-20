@echo off
cd /d "%~dp0"
echo ===== Document Similarity Detection System: first-time setup and start =====
where python >nul 2>nul
if errorlevel 1 (
  echo Python is not installed. Install it from https://www.python.org/downloads/
  echo IMPORTANT: tick "Add Python to PATH" during install, then double-click RUN_ME.bat again.
  pause
  exit /b
)
if not exist venv python -m venv venv
call venv\Scripts\activate.bat
python -m pip install -r requirements.txt
python manage.py migrate
echo.
echo Opening http://127.0.0.1:8000 in your browser. Keep this window open. Press Ctrl+C to stop.
start "" http://127.0.0.1:8000
python manage.py runserver
pause
