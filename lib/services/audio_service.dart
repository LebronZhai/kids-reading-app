import 'package:audioplayers/audioplayers.dart';

/// 音频播放服务
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  final AudioPlayer _bgmPlayer = AudioPlayer();

  bool _soundEnabled = true;
  bool _bgmEnabled = true;

  /// 播放汉字发音
  Future<void> playCharacterSound(String audioPath) async {
    if (!_soundEnabled) return;

    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(audioPath));
    } catch (e) {
      print('播放音频失败: $e');
    }
  }

  /// 播放效果音（点击、正确、错误等）
  Future<void> playEffect(EffectSound effect) async {
    if (!_soundEnabled) return;

    String audioPath;
    switch (effect) {
      case EffectSound.click:
        audioPath = 'audio/effects/click.mp3';
        break;
      case EffectSound.correct:
        audioPath = 'audio/effects/correct.mp3';
        break;
      case EffectSound.wrong:
        audioPath = 'audio/effects/wrong.mp3';
        break;
      case EffectSound.celebrate:
        audioPath = 'audio/effects/celebrate.mp3';
        break;
      case EffectSound.star:
        audioPath = 'audio/effects/star.mp3';
        break;
    }

    try {
      final player = AudioPlayer();
      await player.play(AssetSource(audioPath));
      // 播放完后释放资源
      player.onPlayerComplete.listen((_) {
        player.dispose();
      });
    } catch (e) {
      print('播放效果音失败: $e');
    }
  }

  /// 播放背景音乐
  Future<void> playBackgroundMusic({String? customPath}) async {
    if (!_bgmEnabled) return;

    final audioPath = customPath ?? 'audio/bgm/main.mp3';

    try {
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgmPlayer.setVolume(0.3); // 背景音乐音量较小
      await _bgmPlayer.play(AssetSource(audioPath));
    } catch (e) {
      print('播放背景音乐失败: $e');
    }
  }

  /// 停止背景音乐
  Future<void> stopBackgroundMusic() async {
    await _bgmPlayer.stop();
  }

  /// 暂停背景音乐
  Future<void> pauseBackgroundMusic() async {
    await _bgmPlayer.pause();
  }

  /// 恢复背景音乐
  Future<void> resumeBackgroundMusic() async {
    await _bgmPlayer.resume();
  }

  /// 设置音效开关
  void setSoundEnabled(bool enabled) {
    _soundEnabled = enabled;
  }

  /// 设置背景音乐开关
  void setBgmEnabled(bool enabled) {
    _bgmEnabled = enabled;
    if (!enabled) {
      stopBackgroundMusic();
    }
  }

  /// 释放资源
  void dispose() {
    _audioPlayer.dispose();
    _bgmPlayer.dispose();
  }
}

/// 效果音类型
enum EffectSound {
  click,      // 点击音效
  correct,    // 回答正确
  wrong,      // 回答错误
  celebrate,  // 庆祝音效
  star,       // 获得星星
}
