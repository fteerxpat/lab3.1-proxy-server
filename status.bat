@echo off
echo ===========================================
echo   System Status Check
echo ===========================================

echo.
echo 1. Container Status:
docker-compose ps

echo.
echo 2. Nginx Configuration Test:
docker-compose exec nginx nginx -t

echo.
echo 3. Service Health:
echo    Checking Backend...
docker-compose exec backend wget --quiet --tries=1 --spider http://localhost:3000/api/task && echo Backend UP || echo Backend DOWN

echo.
echo 4. Recent Logs (Last 20 lines):
docker-compose logs --tail=20

echo.
echo ===========================================
echo   Status Check Complete
echo ===========================================
pause
