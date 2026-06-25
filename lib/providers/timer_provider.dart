import 'dart:async';
import 'package:flutter/material.dart';
import '../models/timer_enums.dart';
import '../services/notification_service.dart';
import 'settings_provider.dart';
import 'stats_provider.dart';

class TimerProvider extends ChangeNotifier {
  SettingsProvider? _settings;
  StatsProvider? _stats;

  TimerState state = TimerState.idle;
  TimerMode mode = TimerMode.focus;

  int _remainingSeconds = 25 * 60;
  int _totalSeconds = 25 * 60;
  DateTime? _targetTime;
  Timer? _timer;

  int get remainingSeconds => _remainingSeconds;
  int get totalSeconds => _totalSeconds;

  void updateDependencies(SettingsProvider settings, StatsProvider stats) {
    _settings = settings;
    _stats = stats;
    // Only reset times based on settings if we are not actively running/paused
    if (state == TimerState.idle) {
      _resetTimesBasedOnMode();
    }
  }

  void _resetTimesBasedOnMode() {
    if (_settings == null) return;
    int minutes = mode == TimerMode.focus
        ? _settings!.focusMinutes
        : _settings!.breakMinutes;
    _totalSeconds = minutes * 60;
    _remainingSeconds = _totalSeconds;
    notifyListeners();
  }

  void start() {
    if (state == TimerState.running) return;
    state = TimerState.running;

    // Calculates strict target time to prevent drift when app is suspended in background
    _targetTime = DateTime.now().add(Duration(seconds: _remainingSeconds));

    _timer = Timer.periodic(const Duration(seconds: 1), _tick);
    notifyListeners();
  }

  void pause() {
    if (state != TimerState.running) return;
    state = TimerState.paused;
    _timer?.cancel();
    notifyListeners();
  }

  void reset() {
    state = TimerState.idle;
    _timer?.cancel();
    mode = TimerMode.focus;
    _resetTimesBasedOnMode();
  }

  void skipSession() {
    _timer?.cancel();
    _handleCompletion(skipped: true);
  }

  void _tick(Timer timer) {
    final now = DateTime.now();
    if (now.isAfter(_targetTime!)) {
      _handleCompletion(skipped: false);
    } else {
      _remainingSeconds = _targetTime!.difference(now).inSeconds;
      notifyListeners();
    }
  }

  void _handleCompletion({required bool skipped}) {
    _timer?.cancel();

    if (mode == TimerMode.focus) {
      if (!skipped) {
        _stats?.recordSession(_settings!.focusMinutes);
      }
      if (_settings!.notificationsEnabled) {
        NotificationService.instance.showNotification(
          title: "Focus Complete! 🎯",
          body: "Great job! Time for a short break.",
        );
      }
      mode = TimerMode.breakMode;
    } else {
      if (_settings!.notificationsEnabled) {
        NotificationService.instance.showNotification(
          title: "Break Over! ⏳",
          body: "Ready to focus again?",
        );
      }
      mode = TimerMode.focus;
    }

    state = TimerState.idle;
    _resetTimesBasedOnMode();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
