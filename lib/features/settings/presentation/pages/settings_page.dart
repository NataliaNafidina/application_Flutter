import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme_context.dart';
import '../../../places/presentation/providers/places_providers.dart';
import '../../../places/presentation/providers/search_history_providers.dart';
import '../providers/theme_mode_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeModeAsync = ref.watch(themeModeProvider);
    final isDark = themeModeAsync.value == ThemeMode.dark;
    final selectedFilters = ref.watch(selectedCategoriesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                'Настройки',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            ListTile(
              leading: Icon(
                isDark ? Icons.dark_mode : Icons.light_mode,
                color: context.accentIcon,
              ),
              title: const Text('Тёмная тема'),
              subtitle: Text(
                isDark ? 'Включена' : 'Выключена',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              trailing: Switch(
                value: isDark,
                onChanged: themeModeAsync.isLoading
                    ? null
                    : (value) => ref
                        .read(themeModeProvider.notifier)
                        .setDark(value),
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.filter_alt_off_outlined, color: context.accentIcon),
              title: const Text('Очистить все фильтры'),
              subtitle: Text(
                selectedFilters.isEmpty
                    ? 'Фильтры не выбраны'
                    : 'Выбрано категорий: ${selectedFilters.length}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              enabled: selectedFilters.isNotEmpty,
              onTap: selectedFilters.isEmpty
                  ? null
                  : () => ref
                      .read(selectedCategoriesProvider.notifier)
                      .clearAll(),
            ),
            ListTile(
              leading: Icon(Icons.history, color: context.accentIcon),
              title: const Text('Очистить историю поиска'),
              onTap: () async {
                await ref.read(searchHistoryActionsProvider).clearAll();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('История поиска очищена')),
                  );
                }
              },
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Смотреть туториал'),
              trailing: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: context.accentIcon, width: 2),
                  ),
                  child: Icon(
                    Icons.info_outline,
                    size: 16,
                    color: context.accentIcon,
                  ),
                ),
              ),
              onTap: () => context.go('/onboarding'),
            ),
          ],
        ),
      ),
    );
  }
}
