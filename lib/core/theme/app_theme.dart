import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: const ColorScheme.light(
        primary: AppColors.gold,
        onPrimary: AppColors.ink,
        secondary: AppColors.burgundy,
        onSecondary: Colors.white,
        surface: AppColors.cream,
        onSurface: AppColors.ink,
        tertiary: AppColors.terracotta,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.ink,
        titleTextStyle: _displayFont(Brightness.light).copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w400,
        ),
      ),
      textTheme: _textTheme(Brightness.light),
      dividerColor: AppColors.separator,
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: AppColors.accentBg,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return _bodyFont(Brightness.light).copyWith(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? AppColors.ink : AppColors.textMuted,
          );
        }),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.bgCardFooter,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgSearch,
        hintStyle: _bodyFont(Brightness.light).copyWith(color: AppColors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.ink,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return AppColors.creamDeep;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.gold;
          }
          return AppColors.separator;
        }),
      ),
      iconTheme: const IconThemeData(color: AppColors.ink),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkGold,
        onPrimary: AppColors.darkBg,
        secondary: AppColors.terracotta,
        surface: AppColors.darkBg,
        onSurface: AppColors.darkText,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.darkText,
        titleTextStyle: _displayFont(Brightness.dark).copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w400,
        ),
      ),
      textTheme: _textTheme(Brightness.dark),
      dividerColor: const Color(0xFF3A4A5C),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: AppColors.darkBgElevated,
        backgroundColor: AppColors.darkBg,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return _bodyFont(Brightness.dark).copyWith(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? AppColors.darkText : AppColors.textMuted,
          );
        }),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.darkBgElevated,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkBgElevated,
        hintStyle: _bodyFont(Brightness.dark).copyWith(color: AppColors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.darkGold,
          foregroundColor: AppColors.darkBg,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.darkBg;
          }
          return AppColors.darkText;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.darkGold;
          }
          return AppColors.darkBgElevated;
        }),
      ),
      iconTheme: const IconThemeData(color: AppColors.darkText),
    );
  }

  static TextStyle _displayFont(Brightness brightness) {
    final color =
        brightness == Brightness.light ? AppColors.ink : AppColors.darkText;
    return GoogleFonts.marckScript(
      color: color,
      height: 1.2,
    );
  }

  static TextStyle _bodyFont(Brightness brightness) {
    final color =
        brightness == Brightness.light ? AppColors.textBody : AppColors.textMuted;
    return GoogleFonts.ptSans(
      color: color,
    );
  }

  static TextTheme _textTheme(Brightness brightness) {
    final display = _displayFont(brightness);
    final body = _bodyFont(brightness);
    final titleColor =
        brightness == Brightness.light ? AppColors.ink : AppColors.darkText;

    return TextTheme(
      headlineMedium: display.copyWith(
        fontSize: 26,
        color: titleColor,
      ),
      titleMedium: display.copyWith(
        fontSize: 20,
        color: titleColor,
      ),
      titleSmall: display.copyWith(
        fontSize: 18,
        color: titleColor,
      ),
      bodyMedium: body.copyWith(
        fontSize: 15,
        height: 1.55,
        color: brightness == Brightness.light
            ? AppColors.textBody
            : AppColors.darkText.withValues(alpha: 0.85),
      ),
      bodySmall: body.copyWith(
        fontSize: 14,
        color: AppColors.textMuted,
      ),
      labelLarge: body.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: titleColor,
        letterSpacing: 0.6,
      ),
    );
  }
}
