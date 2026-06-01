import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/storage/theme_mode_storage.dart';
import 'package:nafidina_navigator/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:nafidina_navigator/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:nafidina_navigator/features/settings/domain/settings_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('SettingsModel', () {
    late SharedPreferences prefs;
    late SettingsModel model;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      final repository = SettingsRepositoryImpl(
        SettingsLocalDataSource(prefs),
        ThemeModeStorage(prefs),
      );
      model = SettingsModel(repository);
    });

    test('по умолчанию светлая тема', () async {
      expect(await model.loadThemeMode(), ThemeMode.light);
    });

    test('saveThemeMode сохраняет тёмную тему', () async {
      await model.saveThemeMode(ThemeMode.dark);
      expect(await model.loadThemeMode(), ThemeMode.dark);
    });

    test('setOnboardingCompleted сохраняет флаг', () async {
      await model.setOnboardingCompleted(true);
      expect(await model.isOnboardingCompleted(), isTrue);
    });
  });
}
