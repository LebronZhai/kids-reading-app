import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';
import 'character_card_screen.dart';
import 'listen_game_screen.dart';
import 'spelling_game_screen.dart';
import 'progress_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _learnedCount = 0;
  int _studyDays = 0;

  @override
  void initState() {
    super.initState();
    _loadStats();
    // 启动时播放背景音乐
    AudioService().playBackgroundMusic();
    // 记录今天的学习
    StorageService().incrementStudyDays();
  }

  Future<void> _loadStats() async {
    final learnedCount = await StorageService().getLearnedCount();
    final studyDays = await StorageService().getStudyDays();

    setState(() {
      _learnedCount = learnedCount;
      _studyDays = studyDays;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade100,
              Colors.purple.shade100,
              Colors.pink.shade100,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 顶部标题和统计
              _buildHeader(),

              // 主要功能卡片
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: [
                      _buildMenuCard(
                        title: '识字卡片',
                        icon: Icons.book,
                        color: Colors.orange,
                        onTap: () {
                          AudioService().playEffect(EffectSound.click);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CharacterCardScreen(),
                            ),
                          ).then((_) => _loadStats());
                        },
                      ),
                      _buildMenuCard(
                        title: '听音找字',
                        icon: Icons.hearing,
                        color: Colors.blue,
                        onTap: () {
                          AudioService().playEffect(EffectSound.click);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ListenGameScreen(),
                            ),
                          ).then((_) => _loadStats());
                        },
                      ),
                      _buildMenuCard(
                        title: '拼字游戏',
                        icon: Icons.extension,
                        color: Colors.green,
                        onTap: () {
                          AudioService().playEffect(EffectSound.click);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SpellingGameScreen(),
                            ),
                          ).then((_) => _loadStats());
                        },
                      ),
                      _buildMenuCard(
                        title: '学习进度',
                        icon: Icons.stars,
                        color: Colors.purple,
                        onTap: () {
                          AudioService().playEffect(EffectSound.click);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProgressScreen(),
                            ),
                          ).then((_) => _loadStats());
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            '🌟 识字宝宝 🌟',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.3),
                      offset: const Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2000.ms, color: Colors.white)
              .then()
              .shake(hz: 2, curve: Curves.easeInOutCubic),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatChip(
                icon: Icons.lightbulb,
                label: '已学',
                value: '$_learnedCount 字',
                color: Colors.amber,
              ),
              _buildStatChip(
                icon: Icons.calendar_today,
                label: '坚持',
                value: '$_studyDays 天',
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color,
              color.withOpacity(0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: Colors.white,
            )
                .animate(onPlay: (controller) => controller.repeat())
                .scale(
                  duration: 1500.ms,
                  begin: const Offset(1, 1),
                  end: const Offset(1.1, 1.1),
                  curve: Curves.easeInOut,
                )
                .then()
                .scale(
                  duration: 1500.ms,
                  begin: const Offset(1.1, 1.1),
                  end: const Offset(1, 1),
                  curve: Curves.easeInOut,
                ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms)
        .scale(delay: 100.ms, duration: 600.ms);
  }
}
