import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  late int _focusMinutes;
  late int _breakMinutes;
  late bool _notificationsEnabled;
  late bool _isDarkMode;

  SettingsProvider() {
    _loadSettings();
  }

  int get focusMinutes => _focusMinutes;
  int get breakMinutes => _breakMinutes;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get isDarkMode => _isDarkMode;

  void _loadSettings() {
    _focusMinutes = StorageService.instance.getInt('focus_minutes', 25);
    _breakMinutes = StorageService.instance.getInt('break_minutes', 5);
    _notificationsEnabled = StorageService.instance.getBool(
      'notifications_enabled',
      true,
    );
    _isDarkMode = StorageService.instance.getBool('dark_mode', true);
    notifyListeners();
  }

  void setFocusMinutes(int value) {
    _focusMinutes = value;
    StorageService.instance.setInt('focus_minutes', value);
    notifyListeners();
  }

  void setBreakMinutes(int value) {
    _breakMinutes = value;
    StorageService.instance.setInt('break_minutes', value);
    notifyListeners();
  }

  void toggleNotifications(bool value) {
    _notificationsEnabled = value;
    StorageService.instance.setBool('notifications_enabled', value);
    notifyListeners();
  }

  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    StorageService.instance.setBool('dark_mode', value);
    notifyListeners();
  }
}
