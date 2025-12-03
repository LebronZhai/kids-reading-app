# 🖥️ 识字宝宝 - PC 端（Windows 桌面版）运行指南

完整的安装和运行流程，让应用在 Windows 桌面上运行。

---

## 🎯 为什么选择 PC 端？

| 特性 | PC 桌面版 | Chrome 浏览器 | 手机 APK |
|------|----------|--------------|---------|
| 启动速度 | ⚡⚡⚡ 快 | ⚡ 慢 | ⚡⚡⚡ 快 |
| 功能完整度 | ✅ 100% | ⚠️ 80% | ✅ 100% |
| 震动反馈 | ❌ 无 | ❌ 无 | ✅ 有 |
| 开发调试 | ✅ 方便 | ⚠️ 一般 | ⚠️ 需要设备 |
| 效果预览 | ✅ 优秀 | ⚠️ 一般 | ✅ 完美 |
| **推荐度** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ |

**PC 桌面版是快速预览效果的最佳选择！**

---

## 📋 前提条件

- ✅ Windows 10/11 操作系统
- ✅ 约 3 GB 磁盘空间（D盘或其他盘符）
- ✅ 稳定的网络连接

---

## 🚀 完整安装流程（4步完成）

### 步骤1：下载 Flutter SDK（安装到 D 盘）

#### 1.1 下载

访问以下链接之一：

**中国镜像（推荐，速度快）：**
```
https://flutter.cn/docs/get-started/install/windows
```

**官方地址：**
```
https://docs.flutter.dev/get-started/install/windows
```

点击下载：**flutter_windows_xxx-stable.zip**（约 1.5 GB）

#### 1.2 解压到 D 盘

1. 下载完成后，右键 ZIP 文件 → "解压到..."
2. 选择解压位置：**`D:\flutter`**
3. 解压后确认路径：**`D:\flutter\bin\flutter.bat`**

**重要**：确保路径是 `D:\flutter`，而不是 `D:\flutter\flutter`

#### 1.3 目录结构示例

```
D:\
└── flutter\
    ├── bin\
    │   ├── flutter.bat  ← 应该在这里
    │   └── flutter.dart
    ├── packages\
    ├── examples\
    └── README.md
```

---

### 步骤2：配置环境变量

#### 方法A：使用脚本（推荐）

1. 进入项目文件夹：`C:\Users\Eva\kids_reading_app`
2. 双击运行：**`install_flutter_d_drive.bat`**
3. 等待配置完成

#### 方法B：手动配置

**1. 打开环境变量设置**
- 按 `Win + R`
- 输入：`sysdm.cpl`
- 回车

**2. 编辑 PATH 变量**
- 点击"高级" → "环境变量"
- 在"用户变量"中找到 `Path`
- 点击"编辑" → "新建"
- 添加：**`D:\flutter\bin`**
- 点击"确定"保存

**3. 配置中国镜像（加速下载）**

新建两个环境变量：
- 变量名：`PUB_HOSTED_URL`
  值：`https://pub.flutter-io.cn`

- 变量名：`FLUTTER_STORAGE_BASE_URL`
  值：`https://storage.flutter-io.cn`

**4. 保存并关闭**
- 点击所有"确定"按钮
- **关闭所有命令行窗口**

---

### 步骤3：验证安装

**1. 打开新的命令行窗口**
- 按 `Win + R`，输入 `cmd`，回车

**2. 验证 Flutter**

```bash
flutter --version
```

应该看到：
```
Flutter 3.x.x • channel stable • https://github.com/flutter/flutter.git
Framework • revision xxx
Engine • revision xxx
Tools • Dart 3.x.x • DevTools 2.x.x
```

**3. 运行诊断**

```bash
flutter doctor
```

输出示例：
```
Doctor summary (to see all details, run flutter doctor -v):
[√] Flutter (Channel stable, 3.x.x)
[√] Windows Version (Windows 10 or higher)
[!] Android toolchain (可以忽略)
[√] Visual Studio (可选)
[√] VS Code (可选)
[√] Connected device (1 available)
```

**4. 启用 Windows 桌面支持**

```bash
flutter config --enable-windows-desktop
```

输出：
```
Setting "enable-windows-desktop" value to "true".
```

---

### 步骤4：运行项目

#### 方法A：使用脚本（推荐）

1. 进入项目文件夹：`C:\Users\Eva\kids_reading_app`
2. 双击运行：**`run_on_windows.bat`**
3. 等待编译（首次约 3-5 分钟）
4. Windows 应用窗口会自动打开！

#### 方法B：手动命令

```bash
# 进入项目目录
cd C:\Users\Eva\kids_reading_app

# 启用 Windows 支持
flutter config --enable-windows-desktop

# 获取依赖
flutter pub get

# 运行 Windows 应用
flutter run -d windows
```

---

## 🎮 运行后的效果

应用会在一个独立的 Windows 窗口中打开：

```
┌─────────────────────────────────────┐
│  识字宝宝                    ─ □ ×  │
├─────────────────────────────────────┤
│                                     │
│        🌟 识字宝宝 🌟             │
│                                     │
│     已学 15 字    坚持 3 天        │
│                                     │
│   ┌─────────┐    ┌─────────┐      │
│   │   📚   │    │   👂   │      │
│   │ 识字卡片 │    │ 听音找字 │      │
│   └─────────┘    └─────────┘      │
│                                     │
│   ┌─────────┐    ┌─────────┐      │
│   │   🧩   │    │   ⭐   │      │
│   │ 拼字游戏 │    │ 学习进度 │      │
│   └─────────┘    └─────────┘      │
│                                     │
└─────────────────────────────────────┘
```

**完整功能：**
- ✅ 彩色渐变背景
- ✅ 流畅的卡片动画
- ✅ 识字卡片（点击汉字旋转动画+彩纸效果）
- ✅ 听音找字游戏（10题）
- ✅ 拖拽拼字游戏
- ✅ 学习进度统计
- ✅ 成就徽章系统
- ✅ 角色成长（🥚→🐣→🐥→🦅→🦉）

**PC 端限制：**
- ⚠️ 震动功能不可用（但不影响使用）
- ⚠️ 音频需要真实音频文件（当前是占位符）

---

## ⚡ 热重载（开发神器）

运行后，修改代码可以实时预览：

- 按 **`r`** - 热重载（保留状态）
- 按 **`R`** - 完全重启应用
- 按 **`q`** - 退出应用

示例：
1. 应用运行中
2. 修改代码（如改变颜色）
3. 按 `r` 键
4. 立即看到效果！（无需重启）

---

## 📊 时间预估

| 步骤 | 时间 |
|------|------|
| 下载 Flutter SDK | 5-15分钟 |
| 解压到 D 盘 | 2分钟 |
| 配置环境变量 | 3分钟 |
| 验证安装 | 2分钟 |
| 首次运行编译 | 3-5分钟 |
| **总计** | **约 15-30分钟** |

---

## 🆘 常见问题

### ❓ "flutter: command not found"

**原因**：环境变量未配置或未生效

**解决**：
1. 确认已添加 `D:\flutter\bin` 到 PATH
2. **重新打开**命令行窗口
3. 运行 `echo %PATH%` 检查是否包含 Flutter 路径

---

### ❓ "Visual Studio not found"

**原因**：Windows 桌面开发需要 Visual Studio

**解决方案1（推荐）**：
1. 下载 Visual Studio Community（免费）
2. 地址：https://visualstudio.microsoft.com/zh-hans/
3. 安装时选择"使用C++的桌面开发"工作负载
4. 安装 Windows 10 SDK

**解决方案2（临时）**：
暂时使用 Chrome 浏览器运行：
```bash
flutter run -d chrome
```

---

### ❓ 下载速度慢

**解决**：
1. 使用中国镜像（flutter.cn）
2. 配置镜像环境变量（见步骤2）
3. 或使用手机热点下载

---

### ❓ 编译卡在 "Downloading Web SDK"

**解决**：
```bash
# 清理缓存
flutter clean

# 重新获取
flutter pub get

# 再次运行
flutter run -d windows
```

---

### ❓ 窗口太大或太小

**调整窗口大小**：

编辑 `lib/main.dart`，在 `main()` 函数中添加：

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 设置窗口大小（仅 Windows）
  if (Platform.isWindows) {
    await windowManager.ensureInitialized();
    windowManager.setSize(Size(400, 800)); // 宽400，高800
  }

  runApp(const KidsReadingApp());
}
```

---

## 🔄 构建独立的 Windows EXE

如果想要独立的 .exe 文件：

```bash
# 构建 Release 版本
flutter build windows --release
```

生成的 EXE 位置：
```
build\windows\x64\runner\Release\
```

可以将整个 `Release` 文件夹复制到其他电脑运行。

---

## 📁 Flutter 安装位置对比

| 位置 | 优点 | 缺点 |
|------|------|------|
| **D:\flutter** ✅ | C盘不占空间，推荐 | 无 |
| C:\src\flutter | 官方建议路径 | 占用C盘空间 |
| C:\flutter | 路径短 | 占用C盘，可能需管理员权限 |

**推荐安装到 D:\flutter**

---

## 🎁 快速命令参考

```bash
# 验证安装
flutter doctor

# 启用 Windows 支持
flutter config --enable-windows-desktop

# 查看可用设备
flutter devices

# 运行 Windows 应用
flutter run -d windows

# 运行 Chrome 应用
flutter run -d chrome

# 清理构建
flutter clean

# 获取依赖
flutter pub get

# 升级 Flutter
flutter upgrade
```

---

## 📞 需要帮助？

**遇到问题运行这个命令，把输出发给我：**
```bash
flutter doctor -v
```

**或查看详细日志：**
```bash
flutter run -d windows -v
```

---

## 🎉 成功运行后

恭喜！你现在可以：

1. ✅ 在 PC 上看到完整的应用效果
2. ✅ 体验所有功能（除震动外）
3. ✅ 修改代码实时预览（热重载）
4. ✅ 决定是否构建手机 APK

**接下来可以：**
- 📱 构建手机 APK（见 `手机安装指南.md`）
- 🎨 修改界面和功能
- 📦 添加真实音频文件（见 `ASSETS_GUIDE.md`）
- 🚀 分享给其他人使用

---

## 📝 总结

**Flutter 安装到 D 盘的完整流程：**

1. 下载 Flutter SDK → 解压到 `D:\flutter`
2. 配置环境变量 → 添加 `D:\flutter\bin` 到 PATH
3. 验证安装 → `flutter doctor`
4. 启用 Windows 支持 → `flutter config --enable-windows-desktop`
5. 运行项目 → 双击 `run_on_windows.bat` 或运行 `flutter run -d windows`

祝你使用愉快！🎊
