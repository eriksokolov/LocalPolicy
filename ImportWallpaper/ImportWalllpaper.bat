@echo off
setlocal

set "SOURCE=%CD%\wallpaper.jpg"

set "DEST=C:\Users\Public\wallpaper.jpg"

copy /Y "%SOURCE%" "%DEST%" >nul

reg add "HKCU\Control Panel\Desktop" /v Wallpaper /t REG_SZ /d "%DEST%" /f

echo Wallpaper successfully changed.
pause
