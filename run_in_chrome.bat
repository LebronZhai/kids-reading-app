@echo off
echo ========================================
echo    识字宝宝 - 浏览器运行脚本
echo ========================================
echo.

REM 检查 Flutter 是否已安装
where flutter >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Flutter!
    echo.
    echo 请先安装 Flutter:
    echo 1. 访问: https://flutter.cn/docs/get-started/install/windows
    echo 2. 下载并解压 Flutter SDK
    echo 3. 配置环境变量 PATH
    echo.
    echo 或者手动运行:
    echo   C:\src\flutter\bin\flutter run -d chrome
    echo.
    pause
    exit /b 1
)

echo [1/4] 检测到 Flutter, 版本信息:
flutter --version
echo.

echo [2/4] 启用 Web 支持...
flutter config --enable-web
echo.

echo [3/4] 安装项目依赖...
flutter pub get
echo.

echo [4/4] 启动应用到 Chrome 浏览器...
echo.
echo 提示: 首次编译需要 2-5 分钟，请耐心等待...
echo.
flutter run -d chrome

pause
