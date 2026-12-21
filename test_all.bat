@echo off
cd /d "%~dp0getx_counter"
call flutter analyze --no-fatal-infos
call flutter test
cd /d "%~dp0riverpod_counter"
call flutter analyze --no-fatal-infos
call flutter test
pause
