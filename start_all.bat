@echo off
title Launch CLOTHING Application Suite
echo ===================================================
echo   Starting CLOTHING Multi-Tier Application Suite
echo ===================================================
echo.

cd /d "%~dp0"

echo [1/4] Starting Express Backend Server (Port 4001)...
start "Server - Node.js (Port 4001)" cmd /k "cd /d CLOTHING\server && node index.js"

echo [2/4] Starting Flask Recommendation Engine (Port 5000)...
start "Flask - AI Recommendation (Port 5000)" cmd /k "cd /d CLOTHING\flask && .\venv\Scripts\python.exe app.py"

echo [3/4] Starting Admin Dashboard (Port 3001)...
start "Admin - React (Port 3001)" cmd /k "cd /d CLOTHING\admin && npm start"

echo [4/4] Starting Client Web Store (Port 3000)...
start "Client - React (Port 3000)" cmd /k "cd /d CLOTHING\client && npm start"

echo.
echo ===================================================
echo All 4 services have been launched in separate windows!
echo - Client Store:      http://localhost:3000
echo - Admin Dashboard:   http://localhost:3001
echo - Backend API:       http://localhost:4001
echo - Flask AI Service:  http://127.0.0.1:5000
echo ===================================================
pause
