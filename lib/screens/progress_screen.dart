import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/learning_progress.dart';
import '../services/storage_service.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _learnedCount = 0;
  int _studyDays = 0;
  int _totalScore = 0;
  List<LearningProgress> _progressList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final learnedCount = await StorageService().getLearnedCount();
    final studyDays = await StorageService().getStudyDays();
    final totalScore = await StorageService().getTotalScore();
    final progressList = await StorageService().getAllProgress();

    setState(() {
      _learnedCount = learnedCount;
      _studyDays = studyDays;
      _totalScore = totalScore;
      _progressList = progressList;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('学习进度'),
        backgroundColor: Colors.purple,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.purple.shade300,
                    Colors.pink.shade200,
                  ],
                ),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      // 成就角色
                      _buildCharacterAvatar(),

                      const SizedBox(height: 30),

                      // 统计卡片
                      _buildStatsCards(),

                      const SizedBox(height: 30),

                      // 徽章系统
                      _buildBadges(),

                      const SizedBox(height: 30),

                      // 已学汉字列表
                      if (_progressList.isNotEmpty) _buildLearnedCharacters(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildCharacterAvatar() {
    // 根据学习天数显示不同的角色成长阶段
    String emoji;
    String title;

    if (_studyDays < 3) {
      emoji = '🥚';
      title = '识字小萌蛋';
    } else if (_studyDays < 7) {
      emoji = '🐣';
      title = '识字小鸡';
    } else if (_studyDays < 15) {
      emoji = '🐥';
      title = '识字小鸟';
    } else if (_studyDays < 30) {
      emoji = '🦅';
      title = '识字雄鹰';
    } else {
      emoji = '🦉';
      title = '识字博士';
    }

    return Column(
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.purple.shade400.withOpacity(0.5),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 80),
            ),
          ),
        )
            .animate(onPlay: (controller) => controller.repeat())
            .shimmer(duration: 2000.ms)
            .shake(hz: 2, curve: Curves.easeInOutCubic),
        const SizedBox(height: 16),
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                color: Colors.black26,
                offset: Offset(2, 2),
                blurRadius: 4,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  icon: Icons.lightbulb,
                  label: '已学汉字',
                  value: '$_learnedCount',
                  color: Colors.amber,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  icon: Icons.calendar_today,
                  label: '坚持天数',
                  value: '$_studyDays',
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildStatCard(
            icon: Icons.stars,
            label: '总得分',
            value: '$_totalScore',
            color: Colors.orange,
            wide: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    bool wide = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment:
            wide ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.2, end: 0);
  }

  Widget _buildBadges() {
    final badges = _getBadges();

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
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🏆 成就徽章',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: badges.map((badge) {
              return _buildBadge(
                emoji: badge['emoji'],
                title: badge['title'],
                unlocked: badge['unlocked'],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getBadges() {
    return [
      {
        'emoji': '🌟',
        'title': '初学者',
        'unlocked': _learnedCount >= 1,
      },
      {
        'emoji': '⭐',
        'title': '识字小星星',
        'unlocked': _learnedCount >= 10,
      },
      {
        'emoji': '💫',
        'title': '识字达人',
        'unlocked': _learnedCount >= 30,
      },
      {
        'emoji': '🔥',
        'title': '坚持不懈',
        'unlocked': _studyDays >= 7,
      },
      {
        'emoji': '💪',
        'title': '学习之王',
        'unlocked': _studyDays >= 30,
      },
      {
        'emoji': '🎯',
        'title': '高分选手',
        'unlocked': _totalScore >= 500,
      },
    ];
  }

  Widget _buildBadge({
    required String emoji,
    required String title,
    required bool unlocked,
  }) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: unlocked ? Colors.amber.shade100 : Colors.grey.shade200,
            shape: BoxShape.circle,
            border: Border.all(
              color: unlocked ? Colors.amber : Colors.grey,
              width: 3,
            ),
          ),
          child: Center(
            child: Text(
              emoji,
              style: TextStyle(
                fontSize: 36,
                color: unlocked ? null : Colors.grey,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 80,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: unlocked ? Colors.black87 : Colors.grey,
              fontWeight: unlocked ? FontWeight.w600 : FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildLearnedCharacters() {
    final learnedChars =
        _progressList.where((p) => p.learned).toList();

    if (learnedChars.isEmpty) {
      return const SizedBox();
    }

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
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '📚 已掌握汉字',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              Text(
                '${learnedChars.length} 个',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: learnedChars.map((progress) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.purple.shade100,
                      Colors.pink.shade100,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      progress.character,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${(progress.accuracy * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
