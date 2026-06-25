import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class StatsProvider extends ChangeNotifier {
  int _completedSessions = 0;
  int _totalFocusMinutes = 0;
  int _streak = 0;
  String _lastSessionDateStr = '';

  StatsProvider() {
    _loadStats();
  }

  int get completedSessions => _completedSessions;
  int get totalFocusMinutes => _totalFocusMinutes;
  int get streak => _streak;

  void _loadStats() {
    _completedSessions = StorageService.instance.getInt(
      'completed_sessions',
      0,
    );
    _totalFocusMinutes = StorageService.instance.getInt(
      'total_focus_minutes',
      0,
    );
    _streak = StorageService.instance.getInt('streak', 0);
    _lastSessionDateStr = StorageService.instance.getString(
      'last_session_date',
      '',
    );
    notifyListeners();
  }

  void recordSession(int minutes) {
    _completedSessions++;
    _totalFocusMinutes += minutes;

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    if (_lastSessionDateStr.isNotEmpty) {
      DateTime lastDate = DateTime.parse(_lastSessionDateStr);
      DateTime lastDay = DateTime(lastDate.year, lastDate.month, lastDate.day);
      int daysDifference = today.difference(lastDay).inDays;

      if (daysDifference == 1) {
        _streak++;
      } else if (daysDifference > 1) {
        _streak = 1;
      }
    } else {
      _streak = 1;
    }

    _lastSessionDateStr = now.toIso8601String();

    StorageService.instance.setInt('completed_sessions', _completedSessions);
    StorageService.instance.setInt('total_focus_minutes', _totalFocusMinutes);
    StorageService.instance.setInt('streak', _streak);
    StorageService.instance.setString('last_session_date', _lastSessionDateStr);

    notifyListeners();
  }
}
