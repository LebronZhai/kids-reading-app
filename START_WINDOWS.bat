@echo off
title Kids Reading App - Windows Desktop Version

echo.
echo Starting Kids Reading App on Windows Desktop...
echo.
echo Please wait, this may take 3-5 minutes for first time.
echo.

D:\flutter\bin\flutter.bat config --enable-windows-desktop
D:\flutter\bin\flutter.bat pub get
D:\flutter\bin\flutter.bat run -d windows

pause
