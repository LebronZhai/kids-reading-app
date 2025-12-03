@echo off
chcp 65001 >nul
echo ========================================
echo    识字宝宝 - Windows 桌面版启动
echo ========================================
echo.

REM 检查 Flutter 是否已安装
where flutter >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Flutter!
    echo.
    echo Flutter 可能未安装或环境变量未配置
    echo.
    echo 请按照以下步骤操作:
    echo.
    echo 1. 下载 Flutter SDK
    echo    访问: https://flutter.cn/docs/get-started/install/windows
    echo.
    echo 2. 解压到 D:\flutter (推荐) 或 C:\src\flutter
    echo.
    echo 3. 运行 install_flutter_d_drive.bat 配置环境变量
    echo.
    echo 4. 重启命令行后再次运行此脚本
    echo.
    pause
    exit /b 1
)

echo [✓] 检测到 Flutter
flutter --version
echo.

echo [1/5] 启用 Windows 桌面支持...
flutter config --enable-windows-desktop
echo.

echo [2/5] 清理旧的构建文件...
flutter clean
echo.

echo [3/5] 获取项目依赖...
flutter pub get
echo.

echo [4/5] 检查可用设备...
flutter devices
echo.

echo [5/5] 启动 Windows 桌面应用...
echo.
echo ╔════════════════════════════════════════╗
echo ║   正在启动，请稍候...                  ║
echo ║   首次启动需要编译，约需 3-5 分钟      ║
echo ║   请耐心等待                           ║
echo ╚════════════════════════════════════════╝
echo.

flutter run -d windows

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo    启动失败
    echo ========================================
    echo.
    echo 可能的原因:
    echo 1. Visual Studio 未安装
    echo 2. Windows SDK 未安装
    echo 3. 项目依赖问题
    echo.
    echo 建议运行: flutter doctor -v 查看详细信息
    echo.
)

pause
