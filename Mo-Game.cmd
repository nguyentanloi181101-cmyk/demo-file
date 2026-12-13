@echo off
setlocal
cd /d "%~dp0"
where node.exe >nul 2>&1
if errorlevel 1 (
  echo Khong tim thay Node.js de mo game.
  pause
  exit /b 1
)
set "MDH_GAME_FOLDER=%CD%"
powershell.exe -NoProfile -Command "$url='http://127.0.0.1:8080/game-offline-dev.html'; function Test-Game { try { (Invoke-WebRequest -UseBasicParsing -Uri $url -Method Head -TimeoutSec 2).StatusCode -eq 200 } catch { $false } }; if (-not (Test-Game)) { Start-Process -FilePath (Get-Command node.exe).Source -ArgumentList 'mo-game-local.cjs' -WorkingDirectory $env:MDH_GAME_FOLDER -WindowStyle Hidden; for ($i=0; $i -lt 15; $i++) { if (Test-Game) { break }; Start-Sleep -Milliseconds 300 } }; if (-not (Test-Game)) { exit 1 }; Start-Process $url"
if errorlevel 1 (
  echo Chua mo duoc game o cong 8080. Kiem tra cong va thu lai.
  pause
  exit /b 1
)
