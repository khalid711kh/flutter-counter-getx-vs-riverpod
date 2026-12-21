@echo off
chcp 65001 >nul
echo ===== تجهيز مشروع GetX =====
cd /d "%~dp0getx_counter"
call flutter create . --project-name getx_counter --platforms=android,web,windows
call flutter pub get
echo.
echo ===== تجهيز مشروع Riverpod =====
cd /d "%~dp0riverpod_counter"
call flutter create . --project-name riverpod_counter --platforms=android,web,windows
call flutter pub get
echo.
echo تم التجهيز. للتشغيل:  run_getx.bat  او  run_riverpod.bat
pause
