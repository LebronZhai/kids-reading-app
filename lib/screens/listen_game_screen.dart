import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import '../models/chinese_character.dart';
import '../utils/sample_data.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';

class ListenGameScreen extends StatefulWidget {
  const ListenGameScreen({super.key});

  @override
  State<ListenGameScreen> createState() => _ListenGameScreenState();
}

class _ListenGameScreenState extends State<ListenGameScreen> {
  late List<ChineseCharacter> _allCharacters;
  late ChineseCharacter _correctCharacter;
  late List<ChineseCharacter> _options;

  int _score = 0;
  int _round = 1;
  final int _totalRounds = 10;
  bool _answered = false;
  int? _selectedIndex;

  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _allCharacters = SampleData.getBasicCharacters();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
    _generateQuestion();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _generateQuestion() {
    final random = Random();

    // 随机选择正确答案
    _correctCharacter = _allCharacters[random.nextInt(_allCharacters.length)];

    // 生成选项（包含正确答案和3个错误答案）
    _options = [_correctCharacter];

    while (_options.length < 4) {
      final candidate = _allCharacters[random.nextInt(_allCharacters.length)];
      if (!_options.contains(candidate)) {
        _options.add(candidate);
      }
    }

    // 打乱选项顺序
    _options.shuffle(random);

    // 自动播放发音
    Future.delayed(const Duration(milliseconds: 500), () {
      AudioService().playCharacterSound(_correctCharacter.audioPath);
    });
  }

  void _selectOption(int index) async {
    if (_answered) return;

    setState(() {
      _answered = true;
      _selectedIndex = index;
    });

    final selectedCharacter = _options[index];
    final isCorrect = selectedCharacter.character == _correctCharacter.character;

    if (isCorrect) {
      // 答对了
      AudioService().playEffect(EffectSound.correct);
      _confettiController.play();

      setState(() {
        _score += 10;
      });

      // 记录学习进度
      await StorageService().recordAttempt(_correctCharacter.character, true);
      await StorageService().addScore(10);
    } else {
      // 答错了
      AudioService().playEffect(EffectSound.wrong);
      await StorageService().recordAttempt(_correctCharacter.character, false);
    }

    // 延迟后进入下一题
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (_round < _totalRounds) {
        setState(() {
          _round++;
          _answered = false;
          _selectedIndex = null;
          _generateQuestion();
        });
      } else {
        _showGameOverDialog();
      }
    });
  }

  void _playSound() {
    AudioService().playEffect(EffectSound.click);
    AudioService().playCharacterSound(_correctCharacter.audioPath);
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          '🎉 游戏结束',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 28),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '你的得分',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$_score',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _getEncouragementText(),
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('返回', style: TextStyle(fontSize: 18)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _score = 0;
                _round = 1;
                _answered = false;
                _selectedIndex = null;
                _generateQuestion();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              '再玩一次',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  String _getEncouragementText() {
    final percentage = (_score / (_totalRounds * 10)) * 100;

    if (percentage == 100) {
      return '完美！你真棒！🌟';
    } else if (percentage >= 80) {
      return '很好！继续加油！👍';
    } else if (percentage >= 60) {
      return '不错！再努力一点！💪';
    } else {
      return '加油！多练习就会更好！🎈';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('听音找字'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade300,
              Colors.cyan.shade200,
            ],
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  // 顶部信息栏
                  _buildInfoBar(),

                  const SizedBox(height: 40),

                  // 播放按钮
                  _buildPlayButton(),

                  const SizedBox(height: 40),

                  // 提示文字
                  const Text(
                    '点击正确的汉字',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 选项网格
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 20,
                        ),
                        itemCount: _options.length,
                        itemBuilder: (context, index) {
                          return _buildOptionCard(index);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 彩纸效果
            Align(
              alignment: Alignment.center,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                emissionFrequency: 0.05,
                numberOfParticles: 30,
                gravity: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBar() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              const Text(
                '得分',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              Text(
                '$_score',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          Container(
            width: 2,
            height: 40,
            color: Colors.grey.shade300,
          ),
          Column(
            children: [
              const Text(
                '关卡',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              Text(
                '$_round/$_totalRounds',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: _playSound,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.blue.shade400.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Icon(
          Icons.volume_up,
          size: 50,
          color: Colors.blue,
        ),
      ),
    )
        .animate(onPlay: (controller) => controller.repeat())
        .scale(
          duration: 1500.ms,
          begin: const Offset(1, 1),
          end: const Offset(1.1, 1.1),
        )
        .then()
        .scale(
          duration: 1500.ms,
          begin: const Offset(1.1, 1.1),
          end: const Offset(1, 1),
        );
  }

  Widget _buildOptionCard(int index) {
    final character = _options[index];
    final isSelected = _selectedIndex == index;
    final isCorrect = character.character == _correctCharacter.character;

    Color cardColor;
    if (_answered && isSelected) {
      cardColor = isCorrect ? Colors.green : Colors.red;
    } else if (_answered && isCorrect) {
      cardColor = Colors.green;
    } else {
      cardColor = Colors.white;
    }

    return GestureDetector(
      onTap: () => _selectOption(index),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: cardColor.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                character.character,
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: _answered ? Colors.white : Colors.blue,
                ),
              ),
              if (_answered && isSelected)
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  size: 40,
                  color: Colors.white,
                ).animate().scale(),
            ],
          ),
        ),
      ),
    )
        .animate(delay: (index * 100).ms)
        .fadeIn()
        .scale();
  }
}
