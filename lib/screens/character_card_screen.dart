import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import 'package:vibration/vibration.dart';
import '../models/chinese_character.dart';
import '../utils/sample_data.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';

class CharacterCardScreen extends StatefulWidget {
  const CharacterCardScreen({super.key});

  @override
  State<CharacterCardScreen> createState() => _CharacterCardScreenState();
}

class _CharacterCardScreenState extends State<CharacterCardScreen>
    with SingleTickerProviderStateMixin {
  late List<ChineseCharacter> _characters;
  int _currentIndex = 0;
  bool _showImage = false;
  bool _isAnimating = false;

  late AnimationController _animationController;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _characters = SampleData.getBasicCharacters();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _onCharacterTap() async {
    if (_isAnimating) return;

    setState(() {
      _isAnimating = true;
      _showImage = true;
    });

    final character = _characters[_currentIndex];

    // 播放汉字发音
    AudioService().playCharacterSound(character.audioPath);

    // 播放音效
    AudioService().playEffect(EffectSound.click);

    // 触发振动
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 100);
    }

    // 启动动画
    _animationController.forward(from: 0);

    // 触发彩纸效果
    _confettiController.play();

    // 记录学习进度
    await StorageService().recordAttempt(character.character, true);

    // 延迟后重置状态
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        setState(() {
          _isAnimating = false;
          _showImage = true; // 保持图片显示
        });
      }
    });
  }

  void _nextCharacter() {
    AudioService().playEffect(EffectSound.click);

    setState(() {
      _currentIndex = (_currentIndex + 1) % _characters.length;
      _showImage = false;
      _animationController.reset();
    });
  }

  void _previousCharacter() {
    AudioService().playEffect(EffectSound.click);

    setState(() {
      _currentIndex =
          (_currentIndex - 1 + _characters.length) % _characters.length;
      _showImage = false;
      _animationController.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final character = _characters[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('识字卡片'),
        backgroundColor: Colors.orange,
        elevation: 0,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${_currentIndex + 1}/${_characters.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.orange.shade300,
              Colors.yellow.shade200,
            ],
          ),
        ),
        child: Stack(
          children: [
            // 主要内容
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  // 汉字卡片
                  Expanded(
                    child: Center(
                      child: GestureDetector(
                        onTap: _onCharacterTap,
                        child: _buildCharacterCard(character),
                      ),
                    ),
                  ),

                  // 相关词语
                  if (character.relatedWords.isNotEmpty)
                    _buildRelatedWords(character),

                  // 导航按钮
                  _buildNavigationButtons(),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            // 彩纸效果
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirection: 3.14 / 2,
                emissionFrequency: 0.05,
                numberOfParticles: 20,
                gravity: 0.2,
                colors: const [
                  Colors.red,
                  Colors.blue,
                  Colors.green,
                  Colors.yellow,
                  Colors.pink,
                  Colors.purple,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCharacterCard(ChineseCharacter character) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final scale = 1.0 + (_animationController.value * 0.3);
        final rotation = _animationController.value * 6.28; // 360度旋转

        return Transform.scale(
          scale: scale,
          child: Transform.rotate(
            angle: rotation,
            child: child,
          ),
        );
      },
      child: Container(
        width: 280,
        height: 400,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.shade400.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 汉字
            Text(
              character.character,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 120,
                    color: Colors.deepOrange,
                  ),
            )
                .animate(
                  target: _isAnimating ? 1 : 0,
                )
                .shimmer(
                  duration: 1000.ms,
                  color: Colors.amber,
                )
                .shake(hz: 4, curve: Curves.easeInOutCubic),

            const SizedBox(height: 16),

            // 拼音
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                character.pinyin,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepOrange,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 含义
            Text(
              character.meaning,
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey.shade700,
              ),
            ),

            // 配图（点击后显示）
            if (_showImage)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.image,
                    size: 60,
                    color: Colors.orange,
                  ),
                ).animate().fadeIn().scale(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRelatedWords(ChineseCharacter character) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            '相关词语',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: character.relatedWords.map((word) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  word,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.deepOrange,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavButton(
            icon: Icons.arrow_back,
            onTap: _previousCharacter,
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Text(
              '👆\n点我',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .scale(
                duration: 1000.ms,
                begin: const Offset(1, 1),
                end: const Offset(1.1, 1.1),
              )
              .then()
              .scale(
                duration: 1000.ms,
                begin: const Offset(1.1, 1.1),
                end: const Offset(1, 1),
              ),
          _buildNavButton(
            icon: Icons.arrow_forward,
            onTap: _nextCharacter,
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          size: 32,
          color: Colors.orange,
        ),
      ),
    );
  }
}
