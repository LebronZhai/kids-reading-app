import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';

class SpellingGameScreen extends StatefulWidget {
  const SpellingGameScreen({super.key});

  @override
  State<SpellingGameScreen> createState() => _SpellingGameScreenState();
}

class _SpellingGameScreenState extends State<SpellingGameScreen> {
  // 词语列表
  final List<Map<String, dynamic>> _words = [
    {'word': '太阳', 'hint': '☀️ 白天天上亮亮的', 'image': '🌞'},
    {'word': '月亮', 'hint': '🌙 晚上天上亮亮的', 'image': '🌙'},
    {'word': '大山', 'hint': '⛰️ 很高很大', 'image': '🏔️'},
    {'word': '小鸟', 'hint': '🐦 会飞会唱歌', 'image': '🐦'},
    {'word': '水果', 'hint': '🍎 好吃又健康', 'image': '🍎'},
    {'word': '火车', 'hint': '🚂 呜呜呜～', 'image': '🚂'},
    {'word': '大人', 'hint': '👨 爸爸妈妈', 'image': '👨'},
    {'word': '手指', 'hint': '👉 用来拿东西', 'image': '✋'},
  ];

  late Map<String, dynamic> _currentWord;
  late List<String> _shuffledCharacters;
  List<String?> _answerSlots = [];
  int _score = 0;
  int _round = 1;
  final int _totalRounds = 5;

  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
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
    _currentWord = _words[random.nextInt(_words.length)];

    final word = _currentWord['word'] as String;
    _answerSlots = List.filled(word.length, null);

    // 打乱汉字顺序
    _shuffledCharacters = word.split('')..shuffle(random);

    // 添加一些干扰字符
    final distractors = ['风', '雨', '云', '树', '花', '草', '鱼', '马'];
    final numDistractors = min(2, distractors.length);

    for (int i = 0; i < numDistractors; i++) {
      final distractor = distractors[random.nextInt(distractors.length)];
      if (!_shuffledCharacters.contains(distractor)) {
        _shuffledCharacters.add(distractor);
      }
    }

    _shuffledCharacters.shuffle(random);
  }

  void _onCharacterDrop(String character, int slotIndex) {
    setState(() {
      // 如果该位置已有字符，把它放回候选区
      if (_answerSlots[slotIndex] != null) {
        _shuffledCharacters.add(_answerSlots[slotIndex]!);
      }

      // 放置新字符
      _answerSlots[slotIndex] = character;
      _shuffledCharacters.remove(character);
    });

    AudioService().playEffect(EffectSound.click);

    // 检查是否完成
    if (!_answerSlots.contains(null)) {
      _checkAnswer();
    }
  }

  void _onCharacterReturn(int slotIndex) {
    if (_answerSlots[slotIndex] != null) {
      setState(() {
        _shuffledCharacters.add(_answerSlots[slotIndex]!);
        _answerSlots[slotIndex] = null;
      });

      AudioService().playEffect(EffectSound.click);
    }
  }

  void _checkAnswer() async {
    final userAnswer = _answerSlots.join('');
    final correctAnswer = _currentWord['word'] as String;

    if (userAnswer == correctAnswer) {
      // 答对了
      AudioService().playEffect(EffectSound.celebrate);
      _confettiController.play();

      setState(() {
        _score += 20;
      });

      // 记录每个汉字的学习进度
      for (final char in correctAnswer.split('')) {
        await StorageService().recordAttempt(char, true);
      }
      await StorageService().addScore(20);

      // 延迟后进入下一题
      Future.delayed(const Duration(milliseconds: 2000), () {
        if (_round < _totalRounds) {
          setState(() {
            _round++;
            _generateQuestion();
          });
        } else {
          _showGameOverDialog();
        }
      });
    } else {
      // 答错了
      AudioService().playEffect(EffectSound.wrong);

      for (final char in correctAnswer.split('')) {
        await StorageService().recordAttempt(char, false);
      }

      // 震动反馈并清空答案
      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {
          _shuffledCharacters.addAll(_answerSlots.whereType<String>());
          _answerSlots = List.filled(_answerSlots.length, null);
        });
      });
    }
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
                color: Colors.green,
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
                _generateQuestion();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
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
    final percentage = (_score / (_totalRounds * 20)) * 100;

    if (percentage == 100) {
      return '完美！你真是拼字高手！🌟';
    } else if (percentage >= 80) {
      return '太棒了！继续保持！👍';
    } else if (percentage >= 60) {
      return '很不错！再练练更好！💪';
    } else {
      return '加油！多试几次！🎈';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('拼字游戏'),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade300,
              Colors.teal.shade200,
            ],
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  // 顶部信息
                  _buildInfoBar(),

                  const SizedBox(height: 20),

                  // 提示区域
                  _buildHintArea(),

                  const SizedBox(height: 30),

                  // 答案槽位
                  _buildAnswerSlots(),

                  const SizedBox(height: 40),

                  const Text(
                    '👇 拖动下面的汉字到上方',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 候选字符
                  Expanded(
                    child: _buildCharacterPool(),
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
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                '$_score',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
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
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                '$_round/$_totalRounds',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHintArea() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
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
      child: Column(
        children: [
          Text(
            _currentWord['image'],
            style: const TextStyle(fontSize: 64),
          ),
          const SizedBox(height: 12),
          Text(
            _currentWord['hint'],
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerSlots() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_answerSlots.length, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: DragTarget<String>(
              onAcceptWithDetails: (details) => _onCharacterDrop(details.data, index),
              builder: (context, candidateData, rejectedData) {
                final hasCharacter = _answerSlots[index] != null;

                return GestureDetector(
                  onTap: () => _onCharacterReturn(index),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: hasCharacter ? Colors.white : Colors.white70,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: candidateData.isNotEmpty
                            ? Colors.green
                            : Colors.grey.shade400,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _answerSlots[index] ?? '',
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCharacterPool() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.center,
        children: _shuffledCharacters.map((character) {
          return Draggable<String>(
            data: character,
            feedback: Material(
              color: Colors.transparent,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.green.shade400,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    character,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            childWhenDragging: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  character,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ),
          ).animate().fadeIn().scale();
        }).toList(),
      ),
    );
  }
}
