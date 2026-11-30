@echo off
setlocal
where node >nul 2>&1
if not errorlevel 1 (
    node "%~dp0mo-game-local.cjs" %*
) else (
    py -3 "%~dp0mo-game-local.py" %*
)
set "result=%errorlevel%"
if not "%result%"=="0" echo Khong the mo game. Kiem tra loi o tren.
pause
exit /b %result%
