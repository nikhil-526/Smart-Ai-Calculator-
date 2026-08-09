@echo off
echo ===============================================
echo Smart Calculator - Quick Start
echo ===============================================
echo.

REM Check if dependencies are installed
if not exist "backend\node_modules" (
    echo [ERROR] Backend dependencies not installed!
    echo Please run install.bat first
    echo.
    pause
    exit /b 1
)

if not exist "frontend\node_modules" (
    echo [ERROR] Frontend dependencies not installed!
    echo Please run install.bat first
    echo.
    pause
    exit /b 1
)

REM Check if .env exists
if not exist "backend\.env" (
    echo [WARNING] backend\.env not found!
    echo Creating from .env.example...
    copy "backend\.env.example" "backend\.env"
    echo.
    echo IMPORTANT: Edit backend\.env before continuing
    echo Press any key to open .env file...
    pause >nul
    notepad "backend\.env"
    echo.
    echo After editing .env, press any key to continue...
    pause >nul
)

echo Starting Smart Calculator...
echo.
echo [INFO] Backend will start on http://localhost:5000
echo [INFO] Frontend will start on http://localhost:3000
echo.
echo Press Ctrl+C to stop the servers
echo.

REM Start backend in new window
start "Smart Calculator - Backend" cmd /k "cd /d "%~dp0backend" && npm start"

REM Wait a bit for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend in new window
start "Smart Calculator - Frontend" cmd /k "cd /d "%~dp0frontend" && npm start"

echo.
echo [OK] Both servers are starting...
echo.
echo Backend: http://localhost:5000/health
echo Frontend: http://localhost:3000
echo.
echo Check the new terminal windows for server status
echo.
pause
