@echo off
setlocal enabledelayedexpansion
title Nimbus Smart Restaurant - Launcher
color 0A

echo.
echo  =====================================================
echo   Nimbus Smart Restaurant - Portable XAMPP Launcher
echo  =====================================================
echo.

:: -- Detect XAMPP Root Directory --
set "XAMPP_DIR="
if defined XAMPP_HOME if exist "%XAMPP_HOME%\xampp-control.exe" set "XAMPP_DIR=%XAMPP_HOME%"
if not defined XAMPP_DIR if exist "C:\xampp\xampp-control.exe" set "XAMPP_DIR=C:\xampp"
if not defined XAMPP_DIR if exist "D:\xampp\xampp-control.exe" set "XAMPP_DIR=D:\xampp"
if not defined XAMPP_DIR if exist "%~dp0..\..\xampp-control.exe" (
    for %%I in ("%~dp0..\..") do set "XAMPP_DIR=%%~fI"
)

if not defined XAMPP_DIR (
    echo  [!] Could not auto-detect XAMPP installation.
    echo      Please set XAMPP_HOME or start Apache & MySQL via XAMPP Control Panel.
    pause
    exit /b 1
)

echo  [OK] Detected XAMPP at: %XAMPP_DIR%

:: -- Detect Folder Name under htdocs --
for %%F in ("%~dp0.") do set "PROJECT_FOLDER=%%~nxF"

:: -- Check Apache --
tasklist /FI "IMAGENAME eq httpd.exe" 2>NUL | find /I "httpd.exe" >NUL
if %ERRORLEVEL% EQU 0 (
    echo  [OK] Apache is already running.
) else (
    echo  [..] Starting Apache...
    if exist "%XAMPP_DIR%\apache\logs\httpd.pid" del /Q "%XAMPP_DIR%\apache\logs\httpd.pid"
    start "" /B "%XAMPP_DIR%\apache\bin\httpd.exe"
    echo  [OK] Apache started.
)

:: -- Check MySQL --
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I "mysqld.exe" >NUL
if %ERRORLEVEL% EQU 0 (
    echo  [OK] MySQL is already running.
) else (
    echo  [..] Starting MySQL...
    start "" /B "%XAMPP_DIR%\mysql\bin\mysqld.exe" --defaults-file="%XAMPP_DIR%\mysql\bin\my.ini"
    echo  [OK] MySQL started.
)

:: -- Wait for services --
echo.
echo  Waiting for services to initialize...
timeout /T 4 /NOBREAK >NUL

:: -- Open browser --
set "APP_URL=http://localhost/%PROJECT_FOLDER%/"
echo  Opening Nimbus Smart Restaurant in browser...
echo.
echo  URL: %APP_URL%
echo.
start "" "%APP_URL%"

echo  =====================================================
echo   Done! Press any key to close this window.
echo  =====================================================
echo.
pause >NUL
endlocal
