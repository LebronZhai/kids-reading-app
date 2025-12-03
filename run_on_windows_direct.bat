@echo off
chcp 65001 >nul
echo ========================================
echo    识字宝宝 - Windows 桌面版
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
echo    开始运行 Windows 桌面应用
echo ========================================
echo.

echo [1/4] 启用 Windows 桌面支持...
"%FLUTTER_BIN%" config --enable-windows-desktop
echo.

echo [2/4] 清理旧的构建文件...
"%FLUTTER_BIN%" clean
echo.

echo [3/4] 获取项目依赖...
"%FLUTTER_BIN%" pub get
echo.

echo [4/4] 启动应用...
echo.
echo ╔════════════════════════════════════════╗
echo ║   正在编译和启动应用                   ║
echo ║   首次启动需要 3-5 分钟               ║
echo ║   请耐心等待...                       ║
echo ╚════════════════════════════════════════╝
echo.

"%FLUTTER_BIN%" run -d windows

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo    启动失败
    echo ========================================
    echo.
    echo 可能需要安装 Visual Studio:
    echo 1. 访问: https://visualstudio.microsoft.com/zh-hans/
    echo 2. 下载 Visual Studio Community (免费)
    echo 3. 安装时选择"使用C++的桌面开发"
    echo.
    echo 或尝试浏览器版本: run_in_chrome_direct.bat
    echo.
)

pause
