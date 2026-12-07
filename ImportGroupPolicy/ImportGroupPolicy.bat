@echo off

for %%F in (*.pol) do LGPO.exe /m "%%F"

pause
