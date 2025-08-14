@echo off
echo ========================================
echo Postman Clone Installer Log Viewer
echo ========================================
echo.

if exist "installer.log" (
    echo Recent installer logs:
    echo ----------------------------------------
    type installer.log
    echo ----------------------------------------
) else (
    echo No installer log file found.
    echo Run the installer first to generate logs.
)

echo.
echo Press any key to close...
pause >nul
