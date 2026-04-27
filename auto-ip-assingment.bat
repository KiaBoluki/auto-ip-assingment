@echo off
setlocal enabledelayedexpansion

:: --- AUTO-ADMIN ELEVATION ---
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process -FilePath '%0' -Verb RunAs"
    exit /b
)

:: --- ANSI COLOR CODES ---
set "ESC="
set "Cyan=!ESC![96m"
set "Yellow=!ESC![93m"
set "Red=!ESC![91m"
set "Green=!ESC![92m"
set "Reset=!ESC![0m"


:: --- CONFIGURATION ---
mode con: cols=80 lines=25
title Network IP Cycler Pro
set "adapterName=Wi-Fi"
set "subnetMask=255.255.255.0"
set "gateway=192.168.100.1"
set "dnsPrimary=8.8.8.8"
set "dnsAlternative=1.1.1.1"
set "memoryFile=%~dp0last_ip.txt"
set "pauseTime=5"

:: --- LOAD MEMORY ---
if exist "%memoryFile%" (
    set /p currentSuffix=<"%memoryFile%"
) else (
    set /a currentSuffix=10
)

:loop
echo !currentSuffix!>"%memoryFile%"
cls
echo !Cyan!======================================================================
echo             NETWORK ADAPTER: %adapterName% 
echo             CURRENT TARGET : 192.168.100.!currentSuffix!
echo ======================================================================!Reset!
echo.

:: 1. Apply Settings
echo [!] Applying Settings...
netsh interface ipv4 set address name="%adapterName%" static 192.168.100.!currentSuffix! %subnetMask% %gateway% 1 >nul
netsh interface ipv4 set dns name="%adapterName%" static %dnsPrimary% primary validate=no >nul
netsh interface ipv4 add dns name="%adapterName%" %dnsAlternative% index=2 validate=no >nul
arp -d * >nul 2>&1

:: 2. Efficient Progress Bar (Single Loop)
set "fullBar=###############"
set "emptyBar=               "
for /L %%i in (1,1,!pauseTime!) do (
    :: Calculate bar lengths
    set /a fillLen=%%i
    set /a emptyLen=!pauseTime!-%%i
    
    :: Use string slicing for the bars
    for %%a in (!fillLen!) do set "fill=!fullBar:~0,%%a!"
    for %%b in (!emptyLen!) do set "empty=!emptyBar:~0,%%b!"
    set /a "percent=(%%i * 100) / !pauseTime!"
    cls
    echo !Cyan!======================================================================
    echo             NETWORK ADAPTER: %adapterName% 
    echo             CURRENT TARGET : 192.168.100.!currentSuffix!
    echo ======================================================================!Reset!
    echo.
    echo !Yellow![^^!] Status: Applying Settings... Done.
    echo [!fill!!empty!] !percent!%%!Reset!
    timeout /t 1 /nobreak >nul
)

:: 3. Test Connection
echo.
echo [?] Pinging github.com...
ping -n 1 github.com | find "TTL=" >nul

:: 4. Result Handling
if !errorlevel! equ 0 (
    echo.
    echo !Green!************************************************************
    echo    SUCCESS: Connection established on 192.168.100.!currentSuffix!
    echo ************************************************************!Reset!
    pause
    exit /b
) else (
    echo.
    echo !Red![X] FAILED: GitHub unreachable.!Reset!

    set /a currentSuffix+=1
    if !currentSuffix! gtr 254 set /a currentSuffix=10
    
    echo [^^!] Moving to next IP in 3 seconds...
    timeout /t 3 >nul
    goto loop
)
