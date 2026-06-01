import 'package:flutter/material.dart';

import '../../../../core/storage/theme_mode_storage.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._local, this._themeStorage);

  final SettingsLocalDataSource _local;
  final ThemeModeStorage _themeStorage;

  @override
  Future<ThemeMode> getThemeMode() => _themeStorage.read();

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await _themeStorage.write(mode);
    await _local.setIsDarkTheme(mode == ThemeMode.dark);
  }

  @override
  Future<bool> isOnboardingCompleted() => Future.value(_local.isOnboardingCompleted());

  @override
  Future<void> setOnboardingCompleted(bool value) =>
      _local.setOnboardingCompleted(value);
}
