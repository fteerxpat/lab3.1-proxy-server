@echo off
echo ===========================================
echo   Deploying Application
echo ===========================================

echo Stopping existing containers...
docker-compose down

echo.
echo Starting application...
docker-compose up -d

if %ERRORLEVEL% NEQ 0 (
    echo Error: Deployment failed
    exit /b %ERRORLEVEL%
)

echo.
echo Deployment successful!
echo Services accessible at:
echo   - Frontend/API: http://localhost
timeout /t 5
docker-compose ps
