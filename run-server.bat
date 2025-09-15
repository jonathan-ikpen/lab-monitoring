@echo off
REM run-server.bat - Helper to start the lecturer/server (main.py)
REM Prompts for which Python executable to use (accept venv default) and then runs main.py

:: Ask for Python path (press Enter to use ./venv/Scripts/python.exe)
set /p PY="Python executable to use (press Enter to use .\.venv\Scripts\python.exe): "
if "%PY%"=="" (
    if exist ".\.venv\Scripts\python.exe" (
        set "PY=.\.venv\Scripts\python.exe"
    ) else (
        set "PY=python"
    )
)

:: Ask for window geometry (optional)
set /p GEOM="Optional window geometry (e.g. 1920x1080) or press Enter to skip: "
if not "%GEOM%"=="" (
    set "GEOM_ARG=%GEOM%"
) else (
    set "GEOM_ARG="
)

:: Run the server
echo Starting server with %PY%
%PY% main.py %GEOM_ARG%
pause
