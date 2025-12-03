@echo off
chcp 65001 >nul
echo ========================================
echo    Flutter 环境配置（改进版）
echo ========================================
echo.

REM 检查 Flutter 是否存在
if not exist "D:\flutter\bin\flutter.bat" (
    echo [错误] 未找到 D:\flutter\bin\flutter.bat
    echo.
    echo 请确保 Flutter 已解压到: D:\flutter
    pause
    exit /b 1
)

echo [✓] 找到 Flutter: D:\flutter
echo.

echo ========================================
echo    配置方式选择
echo ========================================
echo.
echo 方式1: 手动配置环境变量（推荐，永久有效）
echo 方式2: 直接运行（无需配置，临时使用）
echo.
set /p choice="请选择 (1 或 2): "

if "%choice%"=="1" (
    goto :manual_config
) else if "%choice%"=="2" (
    goto :direct_run
) else (
    echo 无效选择，默认使用方式2
    goto :direct_run
)

:manual_config
echo.
echo ========================================
echo    方式1: 手动配置环境变量
echo ========================================
echo.
echo 请按照以下步骤操作：
echo.
echo 1. 按 Win + R，输入: sysdm.cpl
echo 2. 点击"高级" → "环境变量"
echo 3. 在"用户变量"中找到 Path
echo 4. 点击"编辑" → "新建"
echo 5. 添加: D:\flutter\bin
echo 6. 点击"确定"保存
echo.
echo 7. 关闭所有命令行窗口
echo 8. 重新打开命令行
echo 9. 运行: flutter doctor
echo.
pause
echo.
echo 现在为你打开系统属性...
start sysdm.cpl
echo.
echo 配置完成后，请：
echo 1. 重新打开命令行
echo 2. 运行: flutter doctor
echo 3. 运行: flutter config --enable-windows-desktop
echo.
pause
exit /b 0

:direct_run
echo.
echo ========================================
echo    方式2: 直接运行（无需配置）
echo ========================================
echo.
echo 使用 D:\flutter\bin\flutter.bat 直接运行
echo 无需配置环境变量
echo.

REM 配置 Flutter 镜像
echo [1/3] 配置 Flutter 中国镜像...
setx PUB_HOSTED_URL "https://pub.flutter-io.cn" >nul 2>&1
setx FLUTTER_STORAGE_BASE_URL "https://storage.flutter-io.cn" >nul 2>&1
echo [✓] 完成
echo.

REM 运行 Flutter doctor
echo [2/3] 运行 Flutter doctor...
D:\flutter\bin\flutter.bat doctor
echo.

REM 启用 Windows 桌面支持
echo [3/3] 启用 Windows 桌面支持...
D:\flutter\bin\flutter.bat config --enable-windows-desktop
echo.

echo ========================================
echo    配置完成！
echo ========================================
echo.
echo 接下来直接运行项目：
echo 双击运行: run_on_windows_direct.bat
echo.
pause
