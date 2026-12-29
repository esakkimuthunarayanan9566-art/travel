@echo off
title Krung Travel - Bangkok Booking Server
cd /d "%~dp0"

echo ==========================================
echo   Krung Travel - Welcome to Bangkok
echo ==========================================
echo.
echo Checking database migrations...
python manage.py migrate --noinput
if errorlevel 1 (
    echo.
    echo [ERROR] Database migration failed. Ensure PostgreSQL is running.
    pause
    exit /b 1
)

echo.
echo Starting Krung Travel server at http://127.0.0.1:8000/
echo   - Landing Page: http://127.0.0.1:8000/
echo   - Dashboard:    http://127.0.0.1:8000/dashboard/
echo   - Admin Panel:  http://127.0.0.1:8000/admin/
echo.
python manage.py runserver 127.0.0.1:8000
pause
