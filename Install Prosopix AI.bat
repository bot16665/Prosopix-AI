@echo off
setlocal
cd /d "%~dp0"
title Prosopix AI installer

set "SRC=%~dp0Prosopix AI"
set "DEST=%LOCALAPPDATA%\Programs\Prosopix AI"

if not exist "%SRC%\Prosopix AI.exe" (
  echo.
  echo ERROR: Prosopix AI.exe was not found next to this installer.
  echo Keep this file together with the Prosopix AI folder and try again.
  echo.
  pause
  exit /b 1
)

echo ================================================
echo  Prosopix AI installer
echo ================================================
echo.
echo Installing to:
echo   %DEST%
echo.

if exist "%DEST%" (
  echo Removing the previous installation...
  rmdir /s /q "%DEST%"
)

echo Copying files (this can take a minute)...
robocopy "%SRC%" "%DEST%" /E /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (
  echo.
  echo ERROR: could not copy the application files.
  echo Close any running Prosopix AI window and try again.
  pause
  exit /b 1
)

copy /y "%~dp0Uninstall Prosopix AI.bat" "%DEST%\Uninstall Prosopix AI.bat" >nul 2>&1

echo Creating shortcuts...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ws = New-Object -ComObject WScript.Shell; foreach ($p in @('%USERPROFILE%\Desktop\Prosopix AI.lnk', '%APPDATA%\Microsoft\Windows\Start Menu\Programs\Prosopix AI.lnk')) { $s = $ws.CreateShortcut($p); $s.TargetPath = '%DEST%\Prosopix AI.exe'; $s.WorkingDirectory = '%DEST%'; $s.IconLocation = '%DEST%\Prosopix AI.exe,0'; $s.Description = 'Prosopix AI - find a person in your photo archive'; $s.Save() }" >nul 2>&1

if errorlevel 1 (
  echo WARNING: shortcuts could not be created.
  echo Start the app from: %DEST%\Prosopix AI.exe
)

echo.
echo ================================================
echo  Prosopix AI is installed.
echo.
echo  Start it from the Desktop shortcut "Prosopix AI",
echo  or from the Start Menu.
echo.
echo  To remove it later, run "Uninstall Prosopix AI.bat"
echo  (it is inside the install folder too).
echo ================================================
echo.
start "" "%DEST%\Prosopix AI.exe"
pause
