/// 汉字数据模型
class ChineseCharacter {
  final String character; // 汉字
  final String pinyin; // 拼音
  final String meaning; // 含义
  final String imagePath; // 配图路径
  final String audioPath; // 音频路径
  final int difficulty; // 难度等级 1-5
  final List<String> relatedWords; // 相关词语

  ChineseCharacter({
    required this.character,
    required this.pinyin,
    required this.meaning,
    required this.imagePath,
    required this.audioPath,
    this.difficulty = 1,
    this.relatedWords = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'character': character,
      'pinyin': pinyin,
      'meaning': meaning,
      'imagePath': imagePath,
      'audioPath': audioPath,
      'difficulty': difficulty,
      'relatedWords': relatedWords,
    };
  }

  factory ChineseCharacter.fromJson(Map<String, dynamic> json) {
    return ChineseCharacter(
      character: json['character'],
      pinyin: json['pinyin'],
      meaning: json['meaning'],
      imagePath: json['imagePath'],
      audioPath: json['audioPath'],
      difficulty: json['difficulty'] ?? 1,
      relatedWords: List<String>.from(json['relatedWords'] ?? []),
    );
  }
}
