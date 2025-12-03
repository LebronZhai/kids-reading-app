@echo off
title Kids Reading App - Chrome Version

echo.
echo Starting Kids Reading App in Chrome...
echo.
echo Please wait, this may take 2-5 minutes for first time.
echo.

D:\flutter\bin\flutter.bat config --enable-web
D:\flutter\bin\flutter.bat pub get
D:\flutter\bin\flutter.bat run -d chrome

pause
