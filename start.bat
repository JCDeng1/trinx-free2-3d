@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo 未偵測到 Node.js，改用 Python 啟動本機伺服器...
  start "" cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:8000"
  python -m http.server 8000
  goto :eof
)
start "" cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:8000"
node server.mjs
