@echo off
echo ===========================================
echo   Building Frontend and Docker Images
echo   Step 1: Building Frontend (Quasar)
echo ===========================================

cd frontend
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo Error: npm install failed
    cd ..
    exit /b %ERRORLEVEL%
)

call npm run build
if %ERRORLEVEL% NEQ 0 (
    echo Error: npm run build failed
    cd ..
    exit /b %ERRORLEVEL%
)
cd ..

echo.
echo ===========================================
echo   Step 2: Building Backend Image
echo ===========================================

docker-compose build
if %ERRORLEVEL% NEQ 0 (
    echo Error: docker-compose build failed
    exit /b %ERRORLEVEL%
)

echo.
echo ===========================================
echo   Build Complete Successfully!
echo ===========================================
pause
