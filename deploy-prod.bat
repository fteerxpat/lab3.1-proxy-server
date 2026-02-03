@echo off
echo ===========================================
echo   PRODUCTION DEPLOYMENT
echo ===========================================
echo.
echo WARNING: This will deploy the production configuration.
echo Ensure you have built the latest version first.
echo.
pause

echo Stopping existing containers...
docker-compose down

echo.
echo Starting production deployment...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d

if %ERRORLEVEL% NEQ 0 (
    echo Error: Production deployment failed
    exit /b %ERRORLEVEL%
)

echo.
echo Production deployment successful!
docker-compose -f docker-compose.yml -f docker-compose.prod.yml ps
