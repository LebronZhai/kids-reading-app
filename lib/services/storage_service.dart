import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/learning_progress.dart';

/// 本地存储服务
class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  Database? _database;
  SharedPreferences? _prefs;

  // Web 平台下的内存存储
  final Map<String, LearningProgress> _memoryStorage = {};

  /// 初始化数据库
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    // Web 平台不支持 sqflite，使用内存存储
    if (kIsWeb) {
      return;
    }

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'kids_reading.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE progress (
            character TEXT PRIMARY KEY,
            learned INTEGER,
            reviewCount INTEGER,
            lastReviewDate TEXT,
            correctCount INTEGER,
            totalAttempts INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE achievements (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            description TEXT,
            unlocked INTEGER,
            unlockedDate TEXT
          )
        ''');
      },
    );
  }

  /// 保存学习进度
  Future<void> saveProgress(LearningProgress progress) async {
    if (_prefs == null) await init();

    // Web 平台使用内存存储
    if (kIsWeb) {
      _memoryStorage[progress.character] = progress;
      return;
    }

    await _database!.insert(
      'progress',
      progress.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// 获取单个汉字的学习进度
  Future<LearningProgress?> getProgress(String character) async {
    if (_prefs == null) await init();

    // Web 平台使用内存存储
    if (kIsWeb) {
      return _memoryStorage[character];
    }

    final List<Map<String, dynamic>> maps = await _database!.query(
      'progress',
      where: 'character = ?',
      whereArgs: [character],
    );

    if (maps.isEmpty) return null;
    return LearningProgress.fromJson(maps.first);
  }

  /// 获取所有学习进度
  Future<List<LearningProgress>> getAllProgress() async {
    if (_prefs == null) await init();

    // Web 平台使用内存存储
    if (kIsWeb) {
      return _memoryStorage.values.toList();
    }

    final List<Map<String, dynamic>> maps = await _database!.query('progress');
    return List.generate(maps.length, (i) {
      return LearningProgress.fromJson(maps[i]);
    });
  }

  /// 记录一次学习尝试
  Future<void> recordAttempt(String character, bool correct) async {
    var progress = await getProgress(character);

    if (progress == null) {
      progress = LearningProgress(
        character: character,
        lastReviewDate: DateTime.now(),
        correctCount: correct ? 1 : 0,
        totalAttempts: 1,
      );
    } else {
      progress = progress.copyWith(
        reviewCount: progress.reviewCount + 1,
        lastReviewDate: DateTime.now(),
        correctCount: progress.correctCount + (correct ? 1 : 0),
        totalAttempts: progress.totalAttempts + 1,
        learned: progress.correctCount + (correct ? 1 : 0) >= 3, // 正确3次算学会
      );
    }

    await saveProgress(progress);
  }

  /// 获取已学会的汉字数量
  Future<int> getLearnedCount() async {
    if (_prefs == null) await init();

    // Web 平台使用内存存储
    if (kIsWeb) {
      return _memoryStorage.values.where((p) => p.learned).length;
    }

    final result = await _database!.rawQuery(
      'SELECT COUNT(*) as count FROM progress WHERE learned = 1'
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// 获取学习天数
  Future<int> getStudyDays() async {
    if (_prefs == null) await init();
    return _prefs!.getInt('study_days') ?? 0;
  }

  /// 增加学习天数
  Future<void> incrementStudyDays() async {
    if (_prefs == null) await init();

    final lastStudyDate = _prefs!.getString('last_study_date');
    final today = DateTime.now().toIso8601String().split('T')[0];

    if (lastStudyDate != today) {
      final days = await getStudyDays();
      await _prefs!.setInt('study_days', days + 1);
      await _prefs!.setString('last_study_date', today);
    }
  }

  /// 获取总游戏分数
  Future<int> getTotalScore() async {
    if (_prefs == null) await init();
    return _prefs!.getInt('total_score') ?? 0;
  }

  /// 增加分数
  Future<void> addScore(int score) async {
    if (_prefs == null) await init();
    final currentScore = await getTotalScore();
    await _prefs!.setInt('total_score', currentScore + score);
  }

  /// 清空所有数据（调试用）
  Future<void> clearAllData() async {
    if (_prefs == null) await init();

    // Web 平台清空内存存储
    if (kIsWeb) {
      _memoryStorage.clear();
      await _prefs!.clear();
      return;
    }

    await _database!.delete('progress');
    await _database!.delete('achievements');
    await _prefs!.clear();
  }
}
