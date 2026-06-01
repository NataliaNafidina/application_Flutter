import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/prefs_keys.dart';

/// Сохранение темы в SharedPreferences (ЛР / step-04).
class ThemeModeStorage {
  ThemeModeStorage(this._prefs);

  final SharedPreferences _prefs;

  Future<ThemeMode> read() async {
    final isDark = _prefs.getBool(PrefsKeys.isDarkTheme) ?? false;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> write(ThemeMode mode) async {
    await _prefs.setBool(PrefsKeys.isDarkTheme, mode == ThemeMode.dark);
  }
}
