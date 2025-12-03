@echo off
echo ==========================================
echo Kids Reading App - Windows Desktop Version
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

echo [1/4] Enable Windows desktop support...
"%FLUTTER_BIN%" config --enable-windows-desktop
echo.

echo [2/4] Clean old build files...
"%FLUTTER_BIN%" clean
echo.

echo [3/4] Get dependencies...
"%FLUTTER_BIN%" pub get
echo.

echo [4/4] Starting Windows app...
echo.
echo This will take 3-5 minutes for the first time.
echo Please wait...
echo.

"%FLUTTER_BIN%" run -d windows

echo.
echo ==========================================
if %errorlevel% neq 0 (
    echo ERROR: Failed to start the app
    echo.
    echo You may need to install Visual Studio:
    echo 1. Visit: https://visualstudio.microsoft.com/
    echo 2. Download Visual Studio Community (free)
    echo 3. Install "Desktop development with C++" workload
    echo.
    echo Or try Chrome version: run_chrome.bat
    echo.
) else (
    echo SUCCESS: App started successfully
    echo.
)

echo Press any key to close this window...
pause >nul
