@echo off
cd /d "%~dp0"

for %%F in (*.reg) do (
    echo Importing: %%F
    reg import "%%F"
)

echo.
echo All registry files processed.
pause