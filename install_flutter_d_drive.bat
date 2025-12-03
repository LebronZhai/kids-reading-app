@echo off
chcp 65001 >nul
echo ========================================
echo    Flutter 安装到 D 盘指南
echo ========================================
echo.
echo 本脚本将引导你安装 Flutter 到 D:\flutter
echo.
echo ========================================
echo    步骤说明
echo ========================================
echo.
echo 1. 下载 Flutter SDK
echo    访问: https://flutter.cn/docs/get-started/install/windows
echo    下载: flutter_windows_xxx-stable.zip
echo.
echo 2. 解压到 D 盘
echo    将 ZIP 解压到: D:\flutter
echo    确保路径是: D:\flutter\bin\flutter.bat
echo.
echo 3. 配置环境变量
echo    本脚本将自动配置环境变量
echo.
pause
echo.
echo ========================================
echo    开始配置环境变量
echo ========================================
echo.

REM 检查 D:\flutter 是否存在
if not exist "D:\flutter\bin\flutter.bat" (
    echo [错误] 未找到 D:\flutter\bin\flutter.bat
    echo.
    echo 请先：
    echo 1. 下载 Flutter SDK
    echo 2. 解压到 D:\flutter
    echo 3. 再运行此脚本
    echo.
    pause
    exit /b 1
)

echo [✓] 找到 Flutter 安装目录: D:\flutter
echo.

echo [1/3] 配置用户环境变量 PATH...
setx PATH "%PATH%;D:\flutter\bin"
echo [✓] 完成
echo.

echo [2/3] 配置 Flutter 中国镜像（加速下载）...
setx PUB_HOSTED_URL "https://pub.flutter-io.cn"
setx FLUTTER_STORAGE_BASE_URL "https://storage.flutter-io.cn"
echo [✓] 完成
echo.

echo [3/3] 启用 Windows 桌面支持...
echo 请关闭此窗口，重新打开命令行，然后运行：
echo   flutter config --enable-windows-desktop
echo.

echo ========================================
echo    配置完成！
echo ========================================
echo.
echo 接下来：
echo 1. 关闭此命令行窗口
echo 2. 重新打开新的命令行窗口
echo 3. 运行: flutter doctor
echo 4. 运行: flutter config --enable-windows-desktop
echo 5. 进入项目目录运行 PC 版本
echo.
pause
