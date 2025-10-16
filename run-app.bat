@echo off
echo ========================================
echo Starting Employee Hierarchy Application
echo ========================================
echo.
echo Stopping any existing Java processes...
taskkill /F /IM java.exe >nul 2>&1
timeout /t 2 >nul

echo.
echo Starting application on port 8081...
echo.
call mvnw.cmd spring-boot:run
pause


