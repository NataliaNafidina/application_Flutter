import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/constants/prefs_keys.dart';
import 'package:nafidina_navigator/core/storage/shared_preferences_provider.dart';
import 'package:nafidina_navigator/core/storage/theme_mode_storage.dart';
import 'package:nafidina_navigator/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:nafidina_navigator/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:nafidina_navigator/features/settings/presentation/providers/theme_mode_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ThemeModeNotifier', () {
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });

    test('loads light theme by default', () async {
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);

      await container.read(themeModeProvider.future);
      expect(container.read(themeModeProvider).value, ThemeMode.light);
    });

    test('persists dark theme to SharedPreferences', () async {
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);

      await container.read(themeModeProvider.future);
      await container.read(themeModeProvider.notifier).setDark(true);

      expect(container.read(themeModeProvider).value, ThemeMode.dark);
      expect(prefs.getBool(PrefsKeys.isDarkTheme), isTrue);

      final repo = SettingsRepositoryImpl(
        SettingsLocalDataSource(prefs),
        ThemeModeStorage(prefs),
      );
      expect(await repo.getThemeMode(), ThemeMode.dark);
    });
  });
}
