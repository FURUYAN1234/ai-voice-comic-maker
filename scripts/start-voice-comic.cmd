@echo off
setlocal
cd /d "%~dp0.."

echo [INFO] Preparing local Japanese speech engines...
node "scripts\local-tts.mjs" --install --all
if errorlevel 1 echo [WARN] Japanese speech engines are unavailable. See the setup messages above.

if /I "%~1"=="--mcp" (
    call "Launch-MCP.cmd" -Action Start
    exit /b
)
echo [INFO] Launching frontend and backend servers...
call npm run dev
exit /b %errorlevel%
