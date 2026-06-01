import 'package:flutter/material.dart';

import '../../domain/repositories/settings_repository.dart';

class SettingsRepositoryMock implements SettingsRepository {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  ThemeMode get themeMode => _themeMode;

  @override
  void setThemeMode(ThemeMode mode) => _themeMode = mode;
}
