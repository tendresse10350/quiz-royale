import 'package:flutter/services.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  bool _enabled = true;

  bool get enabled => _enabled;

  void init() {}

  void setEnabled(bool val) {
    _enabled = val;
  }

  Future<void> playCorrect() async {
    if (!_enabled) return;
    await _playSystemSound(SystemSoundType.click);
  }

  Future<void> playWrong() async {
    if (!_enabled) return;
    await _playSystemSound(SystemSoundType.alert);
  }

  Future<void> playBuzzer() async {
    if (!_enabled) return;
    await _playSystemSound(SystemSoundType.alert);
  }

  Future<void> playTimer() async {
    if (!_enabled) return;
    await HapticFeedback.lightImpact();
  }

  Future<void> playVictory() async {
    if (!_enabled) return;
    await HapticFeedback.heavyImpact();
    await Future.delayed(const Duration(milliseconds: 300));
    await HapticFeedback.heavyImpact();
  }

  Future<void> playLevelUp() async {
    if (!_enabled) return;
    await HapticFeedback.heavyImpact();
  }

  Future<void> playTap() async {
    if (!_enabled) return;
    await HapticFeedback.lightImpact();
  }

  Future<void> playCountdown() async {
    if (!_enabled) return;
    await HapticFeedback.mediumImpact();
  }

  Future<void> _playSystemSound(SystemSoundType type) async {
    try {
      await SystemSound.play(type);
    } catch (_) {}
  }

  void dispose() {}
}
