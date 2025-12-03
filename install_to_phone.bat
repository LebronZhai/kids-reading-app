@echo off
chcp 65001 >nul
echo ========================================
echo    识字宝宝 - 安装到手机
echo ========================================
echo.

REM 检查 APK 是否存在
if not exist "build\app\outputs\flutter-apk\app-release.apk" (
    echo [错误] APK 文件不存在！
    echo.
    echo 请先运行 build_apk.bat 构建 APK
    echo.
    pause
    exit /b 1
)

echo [✓] 找到 APK 文件
echo.

REM 检查 ADB 是否可用
where adb >nul 2>&1
if %errorlevel% neq 0 (
    echo [警告] 未检测到 ADB 工具
    echo.
    echo ADB 通常随 Android Studio 或 Flutter 一起安装
    echo 位置: C:\Users\%USERNAME%\AppData\Local\Android\Sdk\platform-tools
    echo.
    echo 请使用其他方法安装（见下方说明）
    echo.
    goto :manual_install
)

echo [✓] 检测到 ADB 工具
echo.

echo [1/3] 检查已连接的设备...
adb devices
echo.

echo [2/3] 正在安装到手机...
echo 提示:
echo   - 确保手机已开启USB调试
echo   - 确保手机屏幕已解锁
echo   - 手机上可能需要允许安装
echo.

adb install -r build\app\outputs\flutter-apk\app-release.apk

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo    ✓ 安装成功！
    echo ========================================
    echo.
    echo 应用名称: 识字宝宝
    echo 在手机上查找应用图标并打开使用
    echo.
) else (
    echo.
    echo ========================================
    echo    ✗ 安装失败
    echo ========================================
    echo.
    echo 可能的原因:
    echo   1. 手机未连接或USB调试未开启
    echo   2. 手机上未允许安装
    echo   3. 应用签名问题
    echo.
    echo 请尝试手动安装（见下方说明）
    echo.
)

:manual_install
echo ========================================
echo    📱 手动安装方法
echo ========================================
echo.
echo 方法1: 通过文件管理器
echo   1. 将 APK 复制到手机（通过数据线或云盘）
echo   2. APK 位置: build\app\outputs\flutter-apk\app-release.apk
echo   3. 在手机上找到该文件
echo   4. 点击安装
echo   5. 允许"安装未知来源应用"
echo.
echo 方法2: 通过微信/QQ
echo   1. 将 APK 通过微信或QQ发送到手机
echo   2. 在手机上接收文件
echo   3. 点击安装
echo.
echo 方法3: 通过云盘
echo   1. 上传 APK 到百度网盘、OneDrive等
echo   2. 手机上下载
echo   3. 点击安装
echo.

echo 正在打开 APK 所在文件夹...
explorer build\app\outputs\flutter-apk\
echo.

pause
