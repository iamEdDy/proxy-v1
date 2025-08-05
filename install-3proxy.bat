@echo off
setlocal

:: === SETTINGS ===
set "NSSM_PATH=C:\nssm\nssm.exe"
set "PROXY_PATH=C:\3proxy"
set "PROXY_EXE=3proxy.exe"
set "PROXY_CFG=3proxy.cfg"
set "SERVICE_NAME=3proxy"
set "PROXY_PORT=1080"   :: ← CHANGE THIS PORT if you want

:: === CHECK FILES ===
if not exist "%NSSM_PATH%" (
    echo [!] NSSM not found at %NSSM_PATH%
    echo Please place nssm.exe at C:\nssm\nssm.exe
    pause
    exit /b
)

if not exist "%PROXY_PATH%\%PROXY_EXE%" (
    echo [!] 3proxy.exe not found at %PROXY_PATH%\%PROXY_EXE%
    echo Please place 3proxy.exe there.
    pause
    exit /b
)

:: === CREATE CONFIG IF NOT EXISTS ===
if not exist "%PROXY_PATH%\%PROXY_CFG%" (
    echo [+] Creating 3proxy config...
    echo socks -p%PROXY_PORT% > "%PROXY_PATH%\%PROXY_CFG%"
)

:: === INSTALL SERVICE ===
echo [+] Installing 3proxy as a Windows service...
"%NSSM_PATH%" install %SERVICE_NAME% "%PROXY_PATH%\%PROXY_EXE%" %PROXY_CFG%
"%NSSM_PATH%" set %SERVICE_NAME% AppDirectory "%PROXY_PATH%"
"%NSSM_PATH%" set %SERVICE_NAME% DisplayName "3proxy SOCKS5 Proxy"
"%NSSM_PATH%" set %SERVICE_NAME% Description "Runs 3proxy SOCKS5 proxy as a service"
"%NSSM_PATH%" set %SERVICE_NAME% Start SERVICE_AUTO_START
"%NSSM_PATH%" set %SERVICE_NAME% AppRestartDelay 5000

:: === SET CRASH RECOVERY ===
sc failure %SERVICE_NAME% reset= 0 actions= restart/5000

:: === START SERVICE ===
echo [+] Starting 3proxy...
sc start %SERVICE_NAME%

echo.
echo [✓] 3proxy is now running in the background on port %PROXY_PORT%.
echo [i] To uninstall later, run remove-3proxy.bat
pause
endlocal
