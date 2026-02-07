@echo off
net session >nul 2>&1 || (powershell start -verb runas '"%~0"' & exit /b)

echo Stopping Zapret...

sc stop zapret >nul 2>&1
sc stop winws >nul 2>&1

taskkill /f /im winws.exe /t >nul 2>&1

sc stop windivert >nul 2>&1
sc delete windivert >nul 2>&1

echo.
echo Zapret has been stopped and disabled.
pause