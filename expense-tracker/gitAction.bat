@echo off

git add .

REM git commit -m "Auto commit %date% %time%"

set /p msg="Enter commit message: "

git commit -m "%msg%"

git push

pause