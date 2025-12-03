# 🎨 资源文件指南

本文档说明应用所需的资源文件及如何获取和配置。

## 📁 资源文件结构

```
assets/
├── audio/                    # 音频文件
│   ├── yi.mp3               # 汉字"一"的发音
│   ├── er.mp3               # 汉字"二"的发音
│   ├── san.mp3              # 汉字"三"的发音
│   ├── ... (其他汉字发音)
│   ├── effects/             # 音效
│   │   ├── click.mp3       # 点击音效
│   │   ├── correct.mp3     # 答对音效
│   │   ├── wrong.mp3       # 答错音效
│   │   ├── celebrate.mp3   # 庆祝音效
│   │   └── star.mp3        # 获得星星音效
│   └── bgm/                 # 背景音乐
│       └── main.mp3         # 主背景音乐
│
├── images/                   # 图片资源
│   ├── one.png              # 数字1的配图
│   ├── two.png              # 数字2的配图
│   ├── three.png            # 数字3的配图
│   ├── tree.png             # 树木的配图
│   ├── water.png            # 水的配图
│   ├── fire.png             # 火的配图
│   ├── sun.png              # 太阳的配图
│   ├── moon.png             # 月亮的配图
│   ├── mountain.png         # 山的配图
│   ├── stone.png            # 石头的配图
│   ├── person.png           # 人的配图
│   ├── mouth.png            # 嘴巴的配图
│   ├── hand.png             # 手的配图
│   ├── big.png              # 大的配图
│   └── small.png            # 小的配图
│
├── animations/               # 动画文件
│   └── celebration.json     # Lottie 庆祝动画
│
└── fonts/                    # 字体文件
    └── kid_font.ttf          # 可爱字体
```

---

## 🎵 音频文件准备

### 汉字发音（必需）

**所需文件：** 15个汉字的发音MP3

| 汉字 | 文件名 | 拼音 |
|------|--------|------|
| 一 | yi.mp3 | yī |
| 二 | er.mp3 | èr |
| 三 | san.mp3 | sān |
| 木 | mu.mp3 | mù |
| 水 | shui.mp3 | shuǐ |
| 火 | huo.mp3 | huǒ |
| 日 | ri.mp3 | rì |
| 月 | yue.mp3 | yuè |
| 山 | shan.mp3 | shān |
| 石 | shi.mp3 | shí |
| 人 | ren.mp3 | rén |
| 口 | kou.mp3 | kǒu |
| 手 | shou.mp3 | shǒu |
| 大 | da.mp3 | dà |
| 小 | xiao.mp3 | xiǎo |

**获取方式：**

#### 方式1：使用 TTS API（推荐）

使用 Python 脚本批量生成：

```python
# 需要安装: pip install gtts
from gtts import gTTS
import os

characters = {
    'yi': '一', 'er': '二', 'san': '三', 'mu': '木',
    'shui': '水', 'huo': '火', 'ri': '日', 'yue': '月',
    'shan': '山', 'shi': '石', 'ren': '人', 'kou': '口',
    'shou': '手', 'da': '大', 'xiao': '小'
}

os.makedirs('assets/audio', exist_ok=True)

for pinyin, char in characters.items():
    tts = gTTS(text=char, lang='zh-CN')
    tts.save(f'assets/audio/{pinyin}.mp3')
    print(f'生成 {char} -> {pinyin}.mp3')
```

#### 方式2：在线 TTS 服务

- **讯飞语音**: https://www.xfyun.cn/services/online_tts
- **百度语音**: https://ai.baidu.com/tech/speech/tts
- **微软 Azure**: https://azure.microsoft.com/zh-cn/services/cognitive-services/text-to-speech/

#### 方式3：真人录音

使用手机录音应用，录制儿童或清晰的标准发音。

**音频要求：**
- 格式：MP3
- 采样率：44100 Hz
- 比特率：128 kbps
- 时长：1-2秒
- 音量：适中，不过大不过小

---

### 音效文件（推荐）

**所需文件：** 5个音效MP3

| 音效 | 文件名 | 用途 |
|------|--------|------|
| 点击 | click.mp3 | 按钮点击反馈 |
| 正确 | correct.mp3 | 答对时播放 |
| 错误 | wrong.mp3 | 答错时播放 |
| 庆祝 | celebrate.mp3 | 游戏通关或获得成就 |
| 星星 | star.mp3 | 获得徽章 |

**获取网站：**
- [Freesound](https://freesound.org/) - 搜索 "button click", "correct", "wrong"
- [Zapsplat](https://www.zapsplat.com/) - 免费音效库
- [爱给网](https://www.aigei.com/sound/class/) - 中文音效网站

**推荐搜索关键词：**
- click.mp3: "button click", "pop"
- correct.mp3: "success", "ding", "positive"
- wrong.mp3: "error", "buzzer", "negative"
- celebrate.mp3: "celebration", "fanfare", "win"
- star.mp3: "sparkle", "twinkle", "magic"

---

### 背景音乐（可选）

**所需文件：** 1个BGM文件

- 文件名：`main.mp3`
- 风格：轻松、欢快、儿童向
- 时长：2-3分钟（可循环）
- 音量：较小，不干扰学习

**推荐网站：**
- [Incompetech](https://incompetech.com/music/) - Kevin MacLeod 免费音乐
- [Free Music Archive](https://freemusicarchive.org/)
- [YouTube Audio Library](https://www.youtube.com/audiolibrary)

---

## 🖼️ 图片资源准备

### 汉字配图（必需）

**所需文件：** 15张PNG图片（与汉字对应）

| 汉字 | 文件名 | 内容 |
|------|--------|------|
| 一 | one.png | 数字1或一根手指 |
| 二 | two.png | 数字2或两根手指 |
| 三 | three.png | 数字3或三根手指 |
| 木 | tree.png | 一棵树 |
| 水 | water.png | 水滴或河流 |
| 火 | fire.png | 火焰 |
| 日 | sun.png | 太阳 |
| 月 | moon.png | 月亮 |
| 山 | mountain.png | 山峰 |
| 石 | stone.png | 石头 |
| 人 | person.png | 小人 |
| 口 | mouth.png | 嘴巴 |
| 手 | hand.png | 手掌 |
| 大 | big.png | 大象或大球 |
| 小 | small.png | 蚂蚁或小球 |

**图片要求：**
- 格式：PNG（透明背景）
- 尺寸：512x512 px
- 风格：卡通、可爱、Q版
- 颜色：鲜艳、饱和度高

**获取方式：**

#### 方式1：免费图标网站

- [Flaticon](https://www.flaticon.com/) - 搜索对应关键词
- [Freepik](https://www.freepik.com/) - 矢量图
- [Icons8](https://icons8.com/) - 扁平风格图标

**下载步骤：**
1. 搜索关键词（如 "tree", "sun", "water"）
2. 选择卡通/可爱风格
3. 下载 PNG 格式（512px或以上）
4. 重命名为对应文件名

#### 方式2：AI 生成

使用 DALL-E、Midjourney 或 Stable Diffusion 生成：

**提示词模板：**
```
cute cartoon [object], kawaii style, simple flat design,
pastel colors, white background, children's book illustration
```

例如：
```
cute cartoon tree, kawaii style, simple flat design,
pastel colors, white background, children's book illustration
```

#### 方式3：自己绘制

使用 Procreate、Figma、Canva 等工具绘制简单的卡通图案。

---

## 🎭 动画资源（可选）

### Lottie 动画

**所需文件：** JSON 动画文件

- [LottieFiles](https://lottiefiles.com/) - 免费 Lottie 动画库

**推荐动画：**
- 庆祝动画：搜索 "celebration", "confetti"
- 星星闪烁：搜索 "star", "sparkle"
- 加载动画：搜索 "loading"

---

## 🔤 字体文件（可选）

### 可爱中文字体

**推荐免费商用字体：**

1. **站酷快乐体**
   - 下载：https://www.zcool.com.cn/special/zcoolfonts/
   - 风格：圆润可爱
   - 文件名：kid_font.ttf

2. **思源黑体**
   - 下载：https://source.typekit.com/source-han-sans/
   - 风格：清晰易读

3. **阿里巴巴普惠体**
   - 下载：https://fonts.alibabagroup.com/
   - 风格：友好亲切

**安装方式：**
1. 下载 TTF 字体文件
2. 重命名为 `kid_font.ttf`
3. 放入 `assets/fonts/` 目录
4. 确保 `pubspec.yaml` 中已配置

---

## 🚀 快速开始（临时方案）

如果暂时没有资源文件，应用仍可运行（使用占位符）：

1. **创建空目录**
   ```bash
   mkdir -p assets/audio assets/images assets/animations assets/fonts
   mkdir -p assets/audio/effects assets/audio/bgm
   ```

2. **运行应用**
   ```bash
   flutter run
   ```

3. **后续添加资源**
   - 将文件放入对应目录
   - 运行 `flutter clean`
   - 重新运行 `flutter pub get` 和 `flutter run`

---

## 📝 资源清单

使用这个清单确保所有资源都准备好：

### 必需资源
- [ ] 15个汉字发音MP3文件
- [ ] 15张汉字配图PNG文件

### 推荐资源
- [ ] 5个音效文件（click, correct, wrong, celebrate, star）
- [ ] 1个背景音乐文件

### 可选资源
- [ ] Lottie 动画文件
- [ ] 可爱中文字体

---

## 🎯 批量生成脚本

### 使用 Python 批量生成音频

完整脚本（保存为 `generate_audio.py`）：

```python
from gtts import gTTS
import os

# 创建目录
os.makedirs('assets/audio', exist_ok=True)
os.makedirs('assets/audio/effects', exist_ok=True)

# 汉字发音
characters = {
    'yi': '一', 'er': '二', 'san': '三', 'mu': '木',
    'shui': '水', 'huo': '火', 'ri': '日', 'yue': '月',
    'shan': '山', 'shi': '石', 'ren': '人', 'kou': '口',
    'shou': '手', 'da': '大', 'xiao': '小'
}

print('生成汉字发音...')
for pinyin, char in characters.items():
    try:
        tts = gTTS(text=char, lang='zh-CN', slow=False)
        filepath = f'assets/audio/{pinyin}.mp3'
        tts.save(filepath)
        print(f'✓ {char} -> {pinyin}.mp3')
    except Exception as e:
        print(f'✗ {char} 生成失败: {e}')

print('\n完成！')
print(f'生成了 {len(characters)} 个汉字发音文件')
print('文件位置：assets/audio/')
```

运行：
```bash
pip install gtts
python generate_audio.py
```

---

## 💡 提示

1. **优先级**：先准备汉字发音，再添加配图，最后添加音效和背景音乐
2. **测试**：每添加一批资源后运行应用测试
3. **版权**：使用免费资源或确保拥有商业使用权
4. **性能**：图片不要过大，建议512x512px，压缩后使用
5. **扩展**：准备好资源模板后，可以轻松扩展到更多汉字

---

需要帮助？参考主 README.md 文件或安装指南！
