import 'package:flutter/material.dart';

abstract class SettingsRepository {
  ThemeMode get themeMode;

  void setThemeMode(ThemeMode mode);
}
