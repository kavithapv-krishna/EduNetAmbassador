@echo off
:: Creates a Desktop shortcut to START_DENTIAI.bat
set "SCRIPT_PATH=%~dp0START_DENTIAI.bat"
set "SHORTCUT=%USERPROFILE%\Desktop\DentiAI.lnk"

powershell -NoProfile -Command ^
  "$ws = New-Object -ComObject WScript.Shell; ^
   $s = $ws.CreateShortcut('%SHORTCUT%'); ^
   $s.TargetPath = '%SCRIPT_PATH%'; ^
   $s.WorkingDirectory = '%~dp0'; ^
   $s.Description = 'Launch DentiAI Local AI Dental Platform'; ^
   $s.WindowStyle = 1; ^
   $s.Save()"

echo Desktop shortcut "DentiAI" created!
timeout /t 2 /nobreak >nul
