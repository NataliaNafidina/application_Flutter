import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/prefs_keys.dart';

class SettingsLocalDataSource {
  SettingsLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  bool getIsDarkTheme() => _prefs.getBool(PrefsKeys.isDarkTheme) ?? false;

  Future<void> setIsDarkTheme(bool value) =>
      _prefs.setBool(PrefsKeys.isDarkTheme, value);

  bool isOnboardingCompleted() =>
      _prefs.getBool(PrefsKeys.onboardingCompleted) ?? false;

  Future<void> setOnboardingCompleted(bool value) =>
      _prefs.setBool(PrefsKeys.onboardingCompleted, value);
}
