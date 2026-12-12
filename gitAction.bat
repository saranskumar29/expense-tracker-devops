@echo off

set LOGFILE=git_log.txt

echo ======================================== >> %LOGFILE%
echo Run Date: %date% %time% >> %LOGFILE%
echo ======================================== >> %LOGFILE%

echo. >> %LOGFILE%
echo [BEFORE COMMIT - git status] >> %LOGFILE%
git status >> %LOGFILE% 2>&1

git add .

REM git commit -m "Auto commit %date% %time%"

set /p msg="Enter commit message: "

git commit -m "%msg%" >> %LOGFILE% 2>&1

echo. >> %LOGFILE%
echo [AFTER COMMIT - git status] >> %LOGFILE%
git status >> %LOGFILE% 2>&1

git push >> %LOGFILE% 2>&1

echo. >> %LOGFILE%
echo [LAST COMMIT] >> %LOGFILE%
git log -1 --oneline >> %LOGFILE% 2>&1

echo Log saved to %LOGFILE%
pause
