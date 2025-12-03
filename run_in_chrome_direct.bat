@echo off
chcp 65001 >nul
echo ========================================
echo    识字宝宝 - Chrome 浏览器版
echo    (直接运行，无需配置环境变量)
echo ========================================
echo.

REM 设置 Flutter 路径
set FLUTTER_BIN=D:\flutter\bin\flutter.bat

REM 检查 Flutter 是否存在
if not exist "%FLUTTER_BIN%" (
    echo [错误] 未找到 Flutter
    echo 路径: %FLUTTER_BIN%
    echo.
    echo 请确保 Flutter 已解压到: D:\flutter
    pause
    exit /b 1
)

echo [✓] 找到 Flutter
echo 位置: %FLUTTER_BIN%
echo.

REM 显示 Flutter 版本
echo [信息] Flutter 版本:
"%FLUTTER_BIN%" --version
echo.

echo ========================================
echo    开始运行 Chrome 浏览器版
echo ========================================
echo.

echo [1/4] 启用 Web 支持...
"%FLUTTER_BIN%" config --enable-web
echo.

echo [2/4] 清理旧的构建文件...
"%FLUTTER_BIN%" clean
echo.

echo [3/4] 获取项目依赖...
"%FLUTTER_BIN%" pub get
echo.

echo [4/4] 启动应用到 Chrome...
echo.
echo ╔════════════════════════════════════════╗
echo ║   Chrome 浏览器将自动打开              ║
echo ║   首次启动需要 2-5 分钟               ║
echo ║   请耐心等待...                       ║
echo ╚════════════════════════════════════════╝
echo.

"%FLUTTER_BIN%" run -d chrome

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo    启动失败
    echo ========================================
    echo.
    echo 请检查是否已安装 Chrome 浏览器
    echo.
)

pause
