@echo off
echo Starting ROD'S Car Company Application...
echo.

cd /d "%~dp0"

echo Checking Docker...
docker --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Docker is not installed or not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

echo Building and starting services...
docker-compose up -d --build

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Application started successfully!
    echo ========================================
    echo.
    echo Frontend: http://localhost:3000
    echo Backend API: http://localhost:8080/api
    echo.
    echo Admin Login:
    echo   Email: admin@rodstcompany.com
    echo   Password: admin123
    echo.
    echo To view logs: docker-compose logs -f
    echo To stop: docker-compose down
    echo.
) else (
    echo.
    echo ERROR: Failed to start services
    echo Please check Docker Desktop is running
    echo.
)

pause

