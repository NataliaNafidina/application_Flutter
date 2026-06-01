import 'package:flutter/material.dart';

/// Палитра «Петербург»: тёплый крем, бордо, золото, чернила.
abstract final class AppColors {
  static const ink = Color(0xFF1B2838);
  static const inkSoft = Color(0xFF2E4054);
  static const burgundy = Color(0xFF7B2D42);
  static const gold = Color(0xFFB8956A);
  static const goldDark = Color(0xFF8F7048);
  static const terracotta = Color(0xFFC4695A);
  static const cream = Color(0xFFFBF8F3);
  static const creamDeep = Color(0xFFF0E8DC);
  static const textMuted = Color(0xFF7A8794);
  static const textBody = Color(0xFF4A5568);
  static const bgCardFooter = Color(0xFFF0E8DC);
  static const bgSearch = Color(0xFFEDE6DA);
  static const separator = Color(0xFFD4C9BA);

  static const darkBg = Color(0xFF141C24);
  static const darkBgElevated = Color(0xFF243040);
  static const darkText = Color(0xFFF0EBE3);
  static const darkGold = Color(0xFFD4B896);

  // Совместимость со старыми именами в виджетах
  static const navy = ink;
  static const navySoft = inkSoft;
  static const accent = gold;
  static const accentDark = goldDark;
  static const accentBg = Color(0xFFEDE0CF);
}
