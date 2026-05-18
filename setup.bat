@echo off
REM Mediation App Server - Quick Setup Script for Windows
REM This script helps you prepare the server for deployment

echo.
echo ========================================
echo Mediation App Server Setup
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed!
    echo Please download and install from: https://nodejs.org/
    echo Then run this script again.
    pause
    exit /b 1
)

echo [OK] Node.js is installed
node --version

REM Check if npm is installed
where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] npm is not installed!
    pause
    exit /b 1
)

echo [OK] npm is installed
npm --version
echo.

REM Check if .env file exists
if exist .env (
    echo [WARNING] .env file already exists
    echo Current configuration will be used
) else (
    echo [INFO] Creating .env file from template...
    if exist .env.example (
        copy .env.example .env
        echo [OK] .env created. Please edit it with your values
    ) else (
        echo [INFO] .env.example not found, creating minimal .env...
        (
            echo # JWT Secret - Change this to something random and long
            echo JWT_SECRET=change-me-to-random-secret-key-32-chars-minimum
            echo.
            echo # Default admin credentials
            echo DEFAULT_ADMIN_USERNAME=admin
            echo DEFAULT_ADMIN_PASSWORD=admin123
            echo.
            echo # Server port
            echo PORT=3000
        ) > .env
        echo [OK] Minimal .env created
    )
)

echo.
echo [INFO] Installing dependencies...
call npm install

if %errorlevel% neq 0 (
    echo [ERROR] npm install failed!
    pause
    exit /b 1
)

echo.
echo [OK] Setup complete!
echo.
echo Next steps:
echo 1. Edit .env file with your configuration
echo 2. Run: npm start
echo 3. Open http://localhost:3000 in browser
echo 4. Follow DEPLOYMENT_GUIDE.md for online deployment
echo.
pause
