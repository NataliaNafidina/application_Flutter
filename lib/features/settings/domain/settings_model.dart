import 'package:flutter/material.dart';

import 'repositories/settings_repository.dart';

/// Модель настроек приложения (тема, онбординг).
class SettingsModel {
  SettingsModel(this._repository);

  final SettingsRepository _repository;

  Future<ThemeMode> loadThemeMode() => _repository.getThemeMode();

  Future<void> saveThemeMode(ThemeMode mode) => _repository.setThemeMode(mode);

  Future<bool> isOnboardingCompleted() => _repository.isOnboardingCompleted();

  Future<void> setOnboardingCompleted(bool value) =>
      _repository.setOnboardingCompleted(value);
}
