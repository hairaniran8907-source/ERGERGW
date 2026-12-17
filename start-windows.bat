@echo off
title Media Vault
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 goto neednode
node -e "const [a,b]=process.versions.node.split('.').map(Number);process.exit(a>22||(a===22&&b>=13)?0:1)"
if errorlevel 1 goto neednode
if not exist .env (
  >.env echo REQUIRE_SCAN=false
  >>.env echo BASE_URL=http://localhost:3000
  >>.env echo HOST=127.0.0.1
)
if exist node_modules\.ready goto run
echo Installing... please wait a few minutes.
call npm ci
if errorlevel 1 goto failed
echo ok> node_modules\.ready
:run
echo.
echo === Website: http://localhost:3000   Keep this window open. ===
start "" /min cmd /c "timeout /t 5 >nul & start http://localhost:3000"
call npm start
pause
exit /b
:neednode
winget install -e --id OpenJS.NodeJS.LTS
echo.
echo === Close this window and double-click start-windows again. ===
echo === If you see this again, take a screenshot. ===
pause
exit /b
:failed
echo === Install failed. Take a screenshot of this window. ===
pause
