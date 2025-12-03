# 📦 安装指南 - 识字宝宝

这份指南将帮助你从零开始安装和运行识字宝宝应用。

## 📋 目录
1. [安装 Flutter](#安装-flutter)
2. [配置开发环境](#配置开发环境)
3. [运行项目](#运行项目)
4. [常见问题解决](#常见问题解决)

---

## 🔧 安装 Flutter

### Windows

1. **下载 Flutter SDK**
   - 访问：https://flutter.dev/docs/get-started/install/windows
   - 下载最新稳定版 Flutter SDK ZIP文件

2. **解压文件**
   ```
   将 ZIP 文件解压到你想要安装的位置，例如：
   C:\src\flutter
   ```

3. **配置环境变量**
   - 打开"系统属性" → "高级" → "环境变量"
   - 在"用户变量"中找到 `Path`
   - 添加 Flutter bin 目录的完整路径：
     ```
     C:\src\flutter\bin
     ```

4. **验证安装**
   ```bash
   flutter doctor
   ```

### macOS

1. **下载 Flutter SDK**
   ```bash
   cd ~/development
   wget https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_3.x.x-stable.zip
   unzip flutter_macos_3.x.x-stable.zip
   ```

2. **配置环境变量**
   ```bash
   export PATH="$PATH:`pwd`/flutter/bin"

   # 永久添加到 shell 配置
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
   source ~/.zshrc
   ```

3. **验证安装**
   ```bash
   flutter doctor
   ```

### Linux

1. **下载并安装**
   ```bash
   cd ~/development
   wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.x.x-stable.tar.xz
   tar xf flutter_linux_3.x.x-stable.tar.xz
   ```

2. **配置环境变量**
   ```bash
   export PATH="$PATH:$HOME/development/flutter/bin"
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.bashrc
   source ~/.bashrc
   ```

3. **验证安装**
   ```bash
   flutter doctor
   ```

---

## 🛠️ 配置开发环境

### 安装 Android Studio（推荐）

1. **下载 Android Studio**
   - 访问：https://developer.android.com/studio
   - 下载并安装最新版本

2. **安装 Flutter 插件**
   - 打开 Android Studio
   - File → Settings → Plugins
   - 搜索"Flutter"并安装
   - 重启 Android Studio

3. **安装 Android SDK**
   - 打开 SDK Manager
   - 安装 Android SDK Platform-Tools
   - 安装至少一个 Android SDK 版本（推荐最新版）

4. **接受许可协议**
   ```bash
   flutter doctor --android-licenses
   ```
   按 'y' 接受所有许可协议

### 配置 iOS 开发环境（仅 macOS）

1. **安装 Xcode**
   ```bash
   # 从 App Store 安装 Xcode
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```

2. **安装 CocoaPods**
   ```bash
   sudo gem install cocoapods
   ```

3. **配置 iOS 模拟器**
   ```bash
   open -a Simulator
   ```

### 配置 VS Code（可选）

1. **安装 VS Code**
   - 访问：https://code.visualstudio.com/

2. **安装扩展**
   - Flutter
   - Dart
   - Flutter Widget Snippets（可选）

---

## 🚀 运行项目

### 1. 进入项目目录
```bash
cd C:\Users\Eva\kids_reading_app
```

### 2. 安装依赖
```bash
flutter pub get
```

你应该看到类似输出：
```
Running "flutter pub get" in kids_reading_app...
Resolving dependencies...
✓ All dependencies resolved!
```

### 3. 检查可用设备

```bash
flutter devices
```

输出示例：
```
3 connected devices:

sdk gphone64 arm64 (mobile) • emulator-5554 • android-arm64 • Android 13 (API 33)
iPhone 14 Pro (mobile)      • 12345678-ABCD  • ios           • com.apple.CoreSimulator.SimRuntime.iOS-16-0
Chrome (web)                • chrome         • web-javascript• Google Chrome 119
```

### 4. 启动模拟器（如果没有设备）

**Android 模拟器：**
```bash
# 列出可用的模拟器
flutter emulators

# 启动指定模拟器
flutter emulators --launch <emulator_id>
```

**iOS 模拟器（仅 macOS）：**
```bash
open -a Simulator
```

### 5. 运行应用

**方式一：指定设备运行**
```bash
flutter run -d <device_id>

# 例如：
flutter run -d emulator-5554
```

**方式二：自动选择设备**
```bash
flutter run
```

**方式三：热重载模式（开发推荐）**
```bash
flutter run --debug
```

运行成功后，你会看到：
```
✓ Built build\app\outputs\flutter-apk\app-debug.apk
Launching lib\main.dart on sdk gphone64 arm64 in debug mode...
Running Gradle task 'assembleDebug'...
✓ Built build\app\outputs\flutter-apk\app.apk in 45.2s
Installing build\app\outputs\flutter-apk\app.apk...
Debug service listening on ws://127.0.0.1:12345/xxxxx/
Syncing files to device sdk gphone64 arm64...

🔥  To hot reload changes while running, press "r" or "R".
For a more detailed help message, press "h". To quit, press "q".

An Observatory debugger and profiler on sdk gphone64 arm64 is available at: http://127.0.0.1:12345/
The Flutter DevTools debugger and profiler on sdk gphone64 arm64 is available at: http://127.0.0.1:12346/
```

### 6. 热重载（开发时使用）

代码修改后：
- 按 `r` - 热重载（保留状态）
- 按 `R` - 完全重启应用
- 按 `q` - 退出

---

## 🔨 构建发布版本

### Android APK

```bash
# 构建 APK
flutter build apk --release

# 输出位置：
# build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle（推荐上架 Google Play）

```bash
flutter build appbundle --release

# 输出位置：
# build/app/outputs/bundle/release/app-release.aab
```

### iOS IPA（仅 macOS）

```bash
flutter build ios --release

# 然后在 Xcode 中归档和导出
```

---

## ❗ 常见问题解决

### 问题 1: `flutter: command not found`

**解决方法：**
- 检查环境变量是否正确配置
- 重启终端或命令行
- 运行 `echo $PATH`（Linux/macOS）或 `echo %PATH%`（Windows）确认路径包含 Flutter bin 目录

### 问题 2: `flutter doctor` 显示错误

**Android licenses not accepted:**
```bash
flutter doctor --android-licenses
```

**Xcode not configured:**
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

**cmdline-tools component is missing:**
```bash
# 在 Android Studio 的 SDK Manager 中安装 Android SDK Command-line Tools
```

### 问题 3: 依赖下载失败

**解决方法：**
```bash
# 清理依赖
flutter clean

# 重新获取
flutter pub get

# 如果还是失败，尝试使用国内镜像（中国用户）
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
```

### 问题 4: Gradle 下载慢

**解决方法（中国用户）：**

编辑 `android/build.gradle`，修改仓库源：
```gradle
repositories {
    maven { url 'https://maven.aliyun.com/repository/google' }
    maven { url 'https://maven.aliyun.com/repository/jcenter' }
    maven { url 'https://maven.aliyun.com/nexus/content/groups/public' }
    google()
    mavenCentral()
}
```

### 问题 5: 模拟器无法启动

**Android 模拟器：**
- 确保启用了虚拟化（在 BIOS 中）
- 检查 Android Studio 的 AVD Manager
- 尝试创建新的虚拟设备

**iOS 模拟器：**
- 确保 Xcode 已完全安装
- 运行 `sudo xcode-select --install`

### 问题 6: 应用运行后白屏

**解决方法：**
```bash
# 清理构建
flutter clean

# 重新构建
flutter pub get
flutter run
```

### 问题 7: 音频文件无法播放

**原因：** 资源文件未添加或路径错误

**解决方法：**
1. 确保 `assets/audio/` 目录存在
2. 检查 `pubspec.yaml` 中的资源配置：
   ```yaml
   flutter:
     assets:
       - assets/audio/
       - assets/images/
   ```
3. 运行 `flutter clean` 和 `flutter pub get`

---

## 📱 在真机上运行

### Android 真机

1. **启用开发者选项**
   - 设置 → 关于手机
   - 连续点击"版本号" 7次

2. **启用 USB 调试**
   - 设置 → 开发者选项
   - 打开"USB 调试"

3. **连接手机**
   - 用 USB 线连接手机和电脑
   - 手机上允许 USB 调试

4. **验证连接**
   ```bash
   flutter devices
   ```

5. **运行应用**
   ```bash
   flutter run
   ```

### iOS 真机（仅 macOS）

1. **Apple Developer 账号**
   - 需要 Apple ID（免费账号也可以）

2. **在 Xcode 中配置**
   - 打开 `ios/Runner.xcworkspace`
   - 选择开发团队
   - 配置签名

3. **信任证书**
   - 在 iPhone 上：设置 → 通用 → VPN与设备管理
   - 信任开发者证书

4. **运行应用**
   ```bash
   flutter run
   ```

---

## 🎯 下一步

项目运行成功后，你可以：

1. **添加音频资源**
   - 将汉字发音MP3文件放入 `assets/audio/`
   - 文件命名：`yi.mp3`, `er.mp3`, `san.mp3` 等

2. **添加图片资源**
   - 将配图PNG文件放入 `assets/images/`
   - 文件命名：`one.png`, `two.png`, `three.png` 等

3. **扩展汉字库**
   - 编辑 `lib/utils/sample_data.dart`
   - 添加更多 `ChineseCharacter` 对象

4. **自定义样式**
   - 修改 `lib/main.dart` 中的主题颜色
   - 调整各页面的UI布局

5. **测试和优化**
   - 在真机上测试性能
   - 根据儿童使用反馈优化交互

---

## 📞 需要帮助？

如果遇到问题：

1. 运行 `flutter doctor -v` 查看详细诊断信息
2. 查看 Flutter 官方文档：https://flutter.dev/docs
3. 检查项目的 README.md 文件

祝你开发顺利！🎉
