@echo off
:: Doctor Appointment System - Easy Startup Script for Windows
:: This script automatically checks/installs dependencies, prepares the SQLite database, starts the server, and opens the browser.

echo ==========================================================
echo       Doctor Appointment System - Auto Setup & Launch
echo ==========================================================
echo.

:: 1. Navigate to the project directory where the script is located
cd /d "%~dp0\doctorappointment\docappsystem"

:: 2. Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in system PATH!
    echo Please download and install Python from https://www.python.org/
    echo Make sure to check the box "Add Python to PATH" during installation.
    echo.
    pause
    exit /b
)

:: 3. Setup Python Virtual Environment
if not exist "venv_portable" (
    echo [1/3] Creating fresh Python Virtual Environment...
    python -m venv venv_portable
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to create Virtual Environment.
        pause
        exit /b
    )
) else (
    echo [1/3] Python Virtual Environment already exists.
)

:: 4. Upgrade Pip & Install requirements
echo [2/3] Installing/Updating required Python packages (Django, Pillow, PyMySQL, etc.)...
call .\venv_portable\Scripts\activate.bat
python -m pip install --upgrade pip
python -m pip install django pillow pymysql mysqlclient

:: 5. Run Database migrations
echo [3/3] Preparing SQLite database...
python manage.py migrate

:: 6. Open browser and run server
echo.
echo ==========================================================
echo SETUP COMPLETE! Starting server and launching browser...
echo Website will open at: http://127.0.0.1:8000
echo Close this window to stop the server.
echo ==========================================================
echo.

:: Open browser in the background after a 3 second delay
start /b cmd /c "timeout /t 3 >nul && start http://127.0.0.1:8000"

:: Start django server
python manage.py runserver 0.0.0.0:8000

pause
