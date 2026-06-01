import 'package:flutter/material.dart';

import 'app_colors.dart';

extension AppThemeContext on BuildContext {
  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;

  Color get surfaceMuted =>
      isDarkTheme ? AppColors.darkBgElevated : AppColors.accentBg;

  Color get surfaceSubtle =>
      isDarkTheme ? AppColors.darkBgElevated : AppColors.bgSearch;

  Color get accentIcon =>
      isDarkTheme ? AppColors.darkGold : AppColors.accentDark;

  Color get primaryAction =>
      isDarkTheme ? AppColors.darkGold : AppColors.gold;

  Color get onPrimaryAction =>
      isDarkTheme ? AppColors.darkBg : AppColors.ink;
}
