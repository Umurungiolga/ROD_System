@echo off
REM ROD'S Car Company - Deployment Script for Windows

echo Deploying ROD'S Car Company...

REM Check if Docker is installed
where docker >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Docker is not installed. Please install Docker Desktop first.
    exit /b 1
)

REM Check if Docker Compose is installed
where docker-compose >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Docker Compose is not installed. Please install Docker Desktop first.
    exit /b 1
)

REM Build and start services
echo Building and starting containers...
docker-compose up -d --build

echo.
echo Deployment complete!
echo.
echo Service URLs:
echo   - Frontend: http://localhost:3000
echo   - Backend API: http://localhost:8080/api
echo   - Database: localhost:5432
echo.
echo Useful commands:
echo   - View logs: docker-compose logs -f
echo   - Stop services: docker-compose down
echo   - Restart services: docker-compose restart
echo.

pause

