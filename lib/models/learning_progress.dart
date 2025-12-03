/// 学习进度模型
class LearningProgress {
  final String character; // 汉字
  final bool learned; // 是否已学会
  final int reviewCount; // 复习次数
  final DateTime lastReviewDate; // 最后复习日期
  final int correctCount; // 正确次数
  final int totalAttempts; // 总尝试次数

  LearningProgress({
    required this.character,
    this.learned = false,
    this.reviewCount = 0,
    required this.lastReviewDate,
    this.correctCount = 0,
    this.totalAttempts = 0,
  });

  /// 正确率
  double get accuracy {
    if (totalAttempts == 0) return 0;
    return correctCount / totalAttempts;
  }

  /// 是否需要复习（超过7天未复习）
  bool get needsReview {
    final daysSinceReview = DateTime.now().difference(lastReviewDate).inDays;
    return daysSinceReview > 7;
  }

  Map<String, dynamic> toJson() {
    return {
      'character': character,
      'learned': learned ? 1 : 0,
      'reviewCount': reviewCount,
      'lastReviewDate': lastReviewDate.toIso8601String(),
      'correctCount': correctCount,
      'totalAttempts': totalAttempts,
    };
  }

  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    return LearningProgress(
      character: json['character'],
      learned: json['learned'] == 1,
      reviewCount: json['reviewCount'],
      lastReviewDate: DateTime.parse(json['lastReviewDate']),
      correctCount: json['correctCount'],
      totalAttempts: json['totalAttempts'],
    );
  }

  LearningProgress copyWith({
    String? character,
    bool? learned,
    int? reviewCount,
    DateTime? lastReviewDate,
    int? correctCount,
    int? totalAttempts,
  }) {
    return LearningProgress(
      character: character ?? this.character,
      learned: learned ?? this.learned,
      reviewCount: reviewCount ?? this.reviewCount,
      lastReviewDate: lastReviewDate ?? this.lastReviewDate,
      correctCount: correctCount ?? this.correctCount,
      totalAttempts: totalAttempts ?? this.totalAttempts,
    );
  }
}
