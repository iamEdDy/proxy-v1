@echo off
setlocal

set "NSSM_PATH=C:\nssm\nssm.exe"
set "SERVICE_NAME=3proxy"

:: === STOP SERVICE ===
echo [-] Stopping 3proxy service...
sc stop %SERVICE_NAME%

:: === REMOVE SERVICE ===
echo [-] Removing 3proxy service...
"%NSSM_PATH%" remove %SERVICE_NAME% confirm

echo.
echo [✓] 3proxy has been removed.
pause
endlocal
