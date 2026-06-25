import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService._privateConstructor();
  static final StorageService instance = StorageService._privateConstructor();

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Generic Getters/Setters
  int getInt(String key, int defaultValue) =>
      _prefs.getInt(key) ?? defaultValue;
  Future<void> setInt(String key, int value) async =>
      await _prefs.setInt(key, value);

  bool getBool(String key, bool defaultValue) =>
      _prefs.getBool(key) ?? defaultValue;
  Future<void> setBool(String key, bool value) async =>
      await _prefs.setBool(key, value);

  String getString(String key, String defaultValue) =>
      _prefs.getString(key) ?? defaultValue;
  Future<void> setString(String key, String value) async =>
      await _prefs.setString(key, value);
}
