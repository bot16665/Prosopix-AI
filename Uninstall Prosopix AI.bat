@echo off
setlocal
title Prosopix AI uninstaller

set "DEST=%LOCALAPPDATA%\Programs\Prosopix AI"

echo ================================================
echo  Remove Prosopix AI
echo ================================================
echo.

if not exist "%DEST%" (
  echo Prosopix AI is not installed in:
  echo   %DEST%
  echo.
  pause
  exit /b 0
)

choice /c YN /m "Remove Prosopix AI and its shortcuts"
if errorlevel 2 exit /b 0

taskkill /f /im Prosopix AI.exe >nul 2>&1

del "%USERPROFILE%\Desktop\Prosopix AI.lnk" >nul 2>&1
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Prosopix AI.lnk" >nul 2>&1

echo Removing files...
if /i "%~dp0"=="%DEST%\" (
  rem Running from inside the install folder: delete after this window closes.
  start "" cmd /c "timeout /t 2 >nul & rmdir /s /q ""%DEST%"""
) else (
  rmdir /s /q "%DEST%"
)

echo.
echo Prosopix AI has been removed.
echo Your photo index and exported results are left untouched
echo in your "Prosopix AI Results" folder.
echo.
pause
