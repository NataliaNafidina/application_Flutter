import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/settings_repository_mock.dart';
import '../../domain/repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryMock();
});

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    return ref.read(settingsRepositoryProvider).themeMode;
  }

  void setDark(bool isDark) {
    final mode = isDark ? ThemeMode.dark : ThemeMode.light;
    ref.read(settingsRepositoryProvider).setThemeMode(mode);
    state = mode;
  }

  void toggle() => setDark(state != ThemeMode.dark);
}
