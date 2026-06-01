import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = isDark ? AppColors.darkText : AppColors.navy;
    final inactiveColor = AppColors.textMuted;

    return NavigationBar(
      height: 72,
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.menu, color: inactiveColor),
          selectedIcon: Icon(Icons.menu, color: activeColor),
          label: 'Список',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_border, color: inactiveColor),
          selectedIcon: Icon(Icons.favorite, color: activeColor),
          label: 'Избранное',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined, color: inactiveColor),
          selectedIcon: Icon(Icons.settings, color: activeColor),
          label: 'Настройки',
        ),
      ],
    );
  }
}
