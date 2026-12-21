@echo off
REM Uploads any changes in this folder to GitHub (the live map updates in a minute or two).
cd /d "%~dp0"
set "GIT=git"
where git >nul 2>&1 || set "GIT=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"
"%GIT%" add -A
"%GIT%" commit -m "Update web map"
"%GIT%" push
echo.
echo Done. The live map updates in a minute or two: https://rokpangolin.github.io/paris-green-hex/
pause
