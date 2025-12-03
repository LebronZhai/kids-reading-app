@echo off
chcp 65001 >nul
echo ========================================
echo    识字宝宝 - APK 构建脚本
echo ========================================
echo.

REM 检查 Flutter 是否已安装
where flutter >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Flutter!
    echo.
    echo 请先安装 Flutter:
    echo 1. 访问: https://flutter.cn/docs/get-started/install/windows
    echo 2. 下载并解压 Flutter SDK 到 C:\src\flutter
    echo 3. 配置环境变量 PATH: C:\src\flutter\bin
    echo.
    pause
    exit /b 1
)

echo [✓] 检测到 Flutter
flutter --version
echo.

echo [1/4] 清理旧的构建文件...
flutter clean
echo.

echo [2/4] 获取项目依赖...
flutter pub get
echo.

echo [3/4] 构建 APK（Release 版本）...
echo 提示: 首次构建需要 5-10 分钟，请耐心等待...
echo.
flutter build apk --release
echo.

if %errorlevel% equ 0 (
    echo ========================================
    echo    ✓ APK 构建成功！
    echo ========================================
    echo.
    echo APK 文件位置:
    echo   build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo 文件大小:
    for %%A in (build\app\outputs\flutter-apk\app-release.apk) do echo   %%~zA 字节 (约 %%~zA B)
    echo.
    echo ========================================
    echo    📱 安装到手机的方法
    echo ========================================
    echo.
    echo 方法1: USB 数据线安装
    echo   1. 手机开启"开发者选项"和"USB调试"
    echo   2. 连接手机到电脑
    echo   3. 运行: adb install -r build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo 方法2: 文件传输安装
    echo   1. 将 APK 文件复制到手机
    echo   2. 在手机上点击 APK 文件安装
    echo   3. 允许"安装未知来源应用"
    echo.
    echo 方法3: 微信/QQ 传输
    echo   1. 通过微信文件传输助手或QQ发送 APK
    echo   2. 手机接收后点击安装
    echo.

    REM 尝试打开文件所在文件夹
    echo [4/4] 打开 APK 文件夹...
    explorer build\app\outputs\flutter-apk\

) else (
    echo ========================================
    echo    ✗ APK 构建失败
    echo ========================================
    echo.
    echo 请检查错误信息并解决问题
)

echo.
pause
