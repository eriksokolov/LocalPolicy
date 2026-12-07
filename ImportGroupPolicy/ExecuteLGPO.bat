::Move .bat and lgpo.exe to desired subdir for ergonomic policy import
@echo off

for %%F in (*.pol) do LGPO.exe /m "%%F"

pause
