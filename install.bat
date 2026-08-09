@echo off
echo ===============================================
echo Smart Calculator - Automated Setup Script
echo ===============================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed!
    echo Please download and install Node.js from: https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js found: 
node --version
echo.

REM Check if npm is installed
where npm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] npm is not installed!
    pause
    exit /b 1
)

echo [OK] npm found:
npm --version
echo.

echo ===============================================
echo Step 1: Installing Backend Dependencies
echo ===============================================
cd backend
if not exist "package.json" (
    echo [ERROR] backend/package.json not found!
    pause
    exit /b 1
)

echo Installing backend packages...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Backend installation failed!
    pause
    exit /b 1
)
echo [OK] Backend dependencies installed successfully!
echo.

cd ..

echo ===============================================
echo Step 2: Installing Frontend Dependencies
echo ===============================================
cd frontend
if not exist "package.json" (
    echo [ERROR] frontend/package.json not found!
    pause
    exit /b 1
)

echo Installing frontend packages...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Frontend installation failed!
    pause
    exit /b 1
)
echo [OK] Frontend dependencies installed successfully!
echo.

cd ..

echo ===============================================
echo Step 3: Environment Configuration
echo ===============================================

if not exist "backend\.env" (
    if exist "backend\.env.example" (
        echo Creating .env file from .env.example...
        copy "backend\.env.example" "backend\.env"
        echo [WARNING] Please edit backend\.env and update the following:
        echo   - JWT_SECRET: Use a strong random string
        echo   - OPENAI_API_KEY: Add your OpenAI key (optional)
        echo.
    ) else (
        echo [WARNING] .env.example not found!
        echo Please create backend\.env manually.
        echo.
    )
) else (
    echo [OK] .env file already exists
    echo.
)

echo ===============================================
echo Installation Complete! 
echo ===============================================
echo.
echo IMPORTANT NEXT STEPS:
echo.
echo 1. Ensure MongoDB is installed and running
echo    Download from: https://www.mongodb.com/try/download/community
echo.
echo 2. Edit backend\.env file:
echo    - Set a secure JWT_SECRET
echo    - Add OpenAI API key (optional, for AI features)
echo.
echo 3. Start the application:
echo    Terminal 1: cd backend ^& npm start
echo    Terminal 2: cd frontend ^& npm start
echo.
echo 4. Access the app at: http://localhost:3000
echo.
echo For detailed instructions, see SETUP_GUIDE.md
echo ===============================================
echo.
pause
