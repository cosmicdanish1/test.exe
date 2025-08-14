@echo off
echo Creating desktop shortcut...
set DESKTOP=%USERPROFILE%\Desktop
set SHORTCUT=%DESKTOP%\Postman Clone.lnk
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%SHORTCUT%'); $Shortcut.TargetPath = '%~dp0start-app.bat'; $Shortcut.WorkingDirectory = '%~dp0'; $Shortcut.Save()"
echo Shortcut created on desktop!
pause
