@echo off
setlocal

set LOGFILE=git_log.txt

echo =========================================
echo Git Status Before Commit
echo =========================================
git status

echo.>>%LOGFILE%
echo =========================================>>%LOGFILE%
echo %date% %time%>>%LOGFILE%
echo =========================================>>%LOGFILE%
git status >> %LOGFILE% 2>&1

:: Check for changes
git diff --quiet
if not errorlevel 1 goto HAS_CHANGES

git diff --cached --quiet
if not errorlevel 1 goto HAS_CHANGES

echo.
echo No changes detected. Nothing to commit.
echo No changes detected. Nothing to commit. >> %LOGFILE%
goto END

:HAS_CHANGES

echo.
echo Changes found:
git status --short

echo.
set /p msg="Enter commit message: "

git add .

git commit -m "%msg%"
if errorlevel 1 (
    echo Commit failed.
    goto END
)

echo.
echo =========================================
echo Git Status After Commit
echo =========================================
git status

git status >> %LOGFILE% 2>&1

git push

echo.
echo Last Commit:
git log -1 --oneline

git log -1 --oneline >> %LOGFILE% 2>&1

:END
pause