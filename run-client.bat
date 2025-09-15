@echo off
REM run-client.bat - Helper to start the student/client (client.py)
REM Prompts for SERVER_IP and system number, sets env vars, and runs client.py using the venv python if present.

:: Ask for SERVER_IP (press Enter to use 127.0.0.1)
set /p SERVER_IP="Server IP (lecturer) to connect to [127.0.0.1]: "
if "%SERVER_IP%"=="" set "SERVER_IP=127.0.0.1"

:: Ask for system number (press Enter to use 5)
set /p SYSNUM="System number for this client [5]: "
if "%SYSNUM%"=="" set "SYSNUM=5"

:: Choose python (venv if available)
if exist ".\.venv\Scripts\python.exe" (
    set "PY=.\.venv\Scripts\python.exe"
) else (
    set "PY=python"
)

:: Export environment variables for the launched process
set "ITLMS_SERVER_IP=%SERVER_IP%"
set "ITLMS_SYSTEM_NUMBER=%SYSNUM%"

:: Show summary and run
echo Using Python: %PY%
echo SERVER_IP=%ITLMS_SERVER_IP%  SYSTEM_NUMBER=%ITLMS_SYSTEM_NUMBER%
%PY% client.py
pause
