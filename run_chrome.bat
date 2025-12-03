@echo off
echo ==========================================
echo Kids Reading App - Chrome Browser Version
echo ==========================================
echo.

set FLUTTER_BIN=D:\flutter\bin\flutter.bat

if not exist "%FLUTTER_BIN%" (
    echo ERROR: Flutter not found at %FLUTTER_BIN%
    echo.
    echo Please make sure Flutter is extracted to D:\flutter
    echo.
    pause
    exit /b 1
)

echo [OK] Flutter found
echo.

echo [1/4] Enable web support...
"%FLUTTER_BIN%" config --enable-web
echo.

echo [2/4] Clean old build files...
"%FLUTTER_BIN%" clean
echo.

echo [3/4] Get dependencies...
"%FLUTTER_BIN%" pub get
echo.

echo [4/4] Starting Chrome app...
echo.
echo This will take 2-5 minutes for the first time.
echo Please wait...
echo.

"%FLUTTER_BIN%" run -d chrome

echo.
echo ==========================================
if %errorlevel% neq 0 (
    echo ERROR: Failed to start the app
    echo.
    echo Possible reasons:
    echo 1. Chrome browser not installed
    echo 2. Network connection issues
    echo.
) else (
    echo SUCCESS: App started successfully
    echo.
)

echo Press any key to close this window...
pause >nul
