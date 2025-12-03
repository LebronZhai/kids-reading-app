@echo off
chcp 65001 >nul
echo ========================================
echo    Flutter 环境测试
echo ========================================
echo.

set FLUTTER_BIN=D:\flutter\bin\flutter.bat

echo 正在检测 Flutter...
echo.

if not exist "%FLUTTER_BIN%" (
    echo [✗] Flutter 未找到
    echo 路径: %FLUTTER_BIN%
    echo.
    echo 请确保已将 Flutter 解压到: D:\flutter
    pause
    exit /b 1
)

echo [✓] Flutter 找到了
echo 位置: %FLUTTER_BIN%
echo.

echo ========================================
echo    Flutter 版本信息
echo ========================================
echo.
"%FLUTTER_BIN%" --version
echo.

echo ========================================
echo    运行 Flutter Doctor
echo ========================================
echo.
"%FLUTTER_BIN%" doctor
echo.

echo ========================================
echo    测试完成
echo ========================================
echo.
echo 如果上面显示 Flutter 版本信息，说明安装成功！
echo.
echo 接下来可以运行:
echo   - run_on_windows_direct.bat  (PC 桌面版)
echo   - run_in_chrome_direct.bat   (浏览器版)
echo.
pause
