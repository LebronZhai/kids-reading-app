# 🌟 识字宝宝 - 少儿读书识字软件

一款专为儿童设计的互动识字学习应用，画风可爱、Q版，点击触发效果好玩有趣！

## ✨ 核心功能

### 📚 识字卡片
- 15个基础汉字学习
- 点击汉字播放标准发音
- 炫酷动画效果：旋转、缩放、彩纸爆炸
- 拼音标注 + 含义解释
- 相关词语扩展学习
- 震动反馈增强互动体验

### 🎮 互动游戏

#### 听音找字
- 播放汉字发音，从4个选项中找出正确的字
- 答对有庆祝动画和音效
- 10轮游戏，累计得分
- 自动记录学习进度

#### 拼字游戏
- 根据提示图片和文字拼出正确的词语
- 拖拽交互，趣味十足
- 包含干扰字增加挑战性
- 完成后触发彩纸庆祝效果

### 📊 学习进度追踪
- 可视化学习统计（已学汉字数、坚持天数、总得分）
- 角色成长系统（根据学习天数升级）
- 成就徽章系统（6种徽章激励持续学习）
- 已掌握汉字展示（含正确率）
- 本地数据持久化

## 🎨 特色亮点

✅ **可爱Q版界面**
- 彩色渐变背景
- 圆角卡片设计
- 可爱的emoji角色

✅ **丰富动画效果**
- 弹跳、旋转、缩放动画
- 闪烁、抖动效果
- 彩纸庆祝动画
- 流畅的页面过渡

✅ **多感官互动**
- 真实汉字发音
- 点击音效反馈
- 震动触觉反馈
- 视觉动画反馈

✅ **科学学习设计**
- 正确3次判定为已掌握
- 自动记录复习时间
- 错误后可重新尝试
- 鼓励性提示文字

## 🏗️ 技术架构

### 技术栈
- **框架**: Flutter 3.0+
- **语言**: Dart
- **状态管理**: Provider
- **本地存储**: SQLite + SharedPreferences
- **音频播放**: Audioplayers
- **动画**: flutter_animate + Lottie
- **UI组件**: Confetti (彩纸效果)

### 项目结构
```
kids_reading_app/
├── lib/
│   ├── main.dart                 # 应用入口
│   ├── models/                   # 数据模型
│   │   ├── chinese_character.dart
│   │   └── learning_progress.dart
│   ├── screens/                  # 页面
│   │   ├── home_screen.dart
│   │   ├── character_card_screen.dart
│   │   ├── listen_game_screen.dart
│   │   ├── spelling_game_screen.dart
│   │   └── progress_screen.dart
│   ├── services/                 # 服务层
│   │   ├── audio_service.dart
│   │   └── storage_service.dart
│   └── utils/                    # 工具类
│       └── sample_data.dart
├── assets/                       # 资源文件
│   ├── audio/                    # 音频文件
│   ├── images/                   # 图片资源
│   └── animations/               # 动画文件
└── pubspec.yaml                  # 依赖配置
```

## 🚀 快速开始

### 前置要求
- Flutter SDK 3.0 或更高版本
- Android Studio / VS Code
- Android/iOS 模拟器或真机

### 安装步骤

1. **安装 Flutter**（如果还没有安装）

   访问 [Flutter 官网](https://flutter.dev/docs/get-started/install) 按照你的操作系统安装 Flutter。

   安装完成后验证：
   ```bash
   flutter doctor
   ```

2. **克隆或下载项目**
   ```bash
   cd kids_reading_app
   ```

3. **安装依赖**
   ```bash
   flutter pub get
   ```

4. **准备资源文件**（可选，当前使用占位符）

   将以下资源文件放入对应目录：
   - `assets/audio/` - 汉字发音MP3文件
   - `assets/images/` - 汉字配图PNG文件
   - `assets/audio/effects/` - 音效文件

5. **运行应用**
   ```bash
   # 查看可用设备
   flutter devices

   # 运行到指定设备
   flutter run -d <device_id>

   # 或直接运行（会自动选择设备）
   flutter run
   ```

6. **构建发布版本**

   Android APK:
   ```bash
   flutter build apk --release
   ```

   iOS IPA:
   ```bash
   flutter build ios --release
   ```

## 📝 待完善功能

### 当前版本使用占位符的部分
- [ ] 汉字发音音频文件（需录制或使用TTS API）
- [ ] 汉字配图（需设计或采购）
- [ ] 背景音乐（需添加可爱的背景音乐）
- [ ] 音效文件（点击、正确、错误等音效）

### 可扩展功能
- [ ] 更多汉字内容（扩展到常用500-1000字）
- [ ] 更多游戏类型（描红练习、连连看等）
- [ ] 家长模式（查看学习报告）
- [ ] 云端同步（跨设备学习进度同步）
- [ ] 语音识别（让孩子读出汉字进行检测）
- [ ] 自定义汉字库（家长可添加汉字）

## 🎯 使用建议

### 资源获取推荐

1. **汉字发音**
   - 使用 [讯飞语音](https://www.xfyun.cn/) TTS API
   - 使用 [百度语音](https://ai.baidu.com/tech/speech) TTS
   - 录制真人儿童发音

2. **插图资源**
   - [Flaticon](https://www.flaticon.com/) - 免费图标
   - [Freepik](https://www.freepik.com/) - 免费矢量图
   - [unDraw](https://undraw.co/) - 可爱插图

3. **音效资源**
   - [Freesound](https://freesound.org/) - 免费音效
   - [爱给网](https://www.aigei.com/) - 中文音效网站
   - [Zapsplat](https://www.zapsplat.com/) - 免费音效库

4. **字体资源**
   - [站酷字体](https://www.zcool.com.cn/special/zcoolfonts/) - 免费商用
   - [思源黑体](https://source.typekit.com/source-han-sans/) - Google 开源

## 🔧 常见问题

### Q: 运行时没有声音？
A: 确保 `assets/audio/` 目录下有相应的音频文件，并在 `pubspec.yaml` 中正确配置了资源路径。

### Q: 动画效果卡顿？
A: 在真机上运行会比模拟器流畅。Release版本性能会更好。

### Q: 如何添加更多汉字？
A: 编辑 `lib/utils/sample_data.dart` 文件，在 `getBasicCharacters()` 方法中添加新的 `ChineseCharacter` 对象。

### Q: 可以在Windows/macOS上运行吗？
A: 当前主要为移动端设计，但Flutter支持跨平台。需要调整部分UI适配桌面端。

## 📄 许可证

本项目仅供学习和个人使用。

## 💡 贡献

欢迎提出建议和改进意见！

---

**开发者**: Claude Code
**创建日期**: 2025
**版本**: v1.0.0

祝小朋友们学习愉快！🎉
