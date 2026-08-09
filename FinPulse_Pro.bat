@echo off
title FinPulse Pro - SciLab Desktop App Launcher
color 0A
cls
echo ================================================================
echo           FINPULSE PRO - FINANCIAL INTELLIGENCE SUITE
echo ================================================================
echo.
echo Launching SciLab native GUI application...
echo.

set SCILAB_EXE="C:\Program Files\scilab-2026.1.0\bin\WScilex.exe"
set APP_SCRIPT="%~dp0business_recommendation_app.sce"

if exist %SCILAB_EXE% (
    start "" %SCILAB_EXE% -e "cd '%~dp0'; exec('%APP_SCRIPT%', -1);"
    echo Application launched successfully!
) else (
    echo [ERROR] SciLab 2026.1.0 was not found at %SCILAB_EXE%.
    echo Please ensure SciLab is installed.
    pause
)
exit
