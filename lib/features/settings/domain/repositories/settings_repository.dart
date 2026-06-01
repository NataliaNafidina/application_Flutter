import 'package:flutter/material.dart';

abstract class SettingsRepository {
  Future<ThemeMode> getThemeMode();

  Future<void> setThemeMode(ThemeMode mode);

  Future<bool> isOnboardingCompleted();

  Future<void> setOnboardingCompleted(bool value);
}
