import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers/connectivity_providers.dart';
import '../../../../core/providers/network_providers.dart';
import '../../../../core/widgets/async_error_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../favorites/presentation/providers/favorites_providers.dart';
import '../providers/places_providers.dart';
import '../widgets/place_card.dart';
import '../widgets/places_search_bar.dart';

class PlacesListPage extends ConsumerWidget {
  const PlacesListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placesAsync = ref.watch(placesListProvider);
    final favoritesAsync = ref.watch(favoritesIdsProvider);
    final favorites = favoritesAsync.value ?? const <String>{};
    final usingMock = ref.watch(usingMockFallbackProvider);
    final usingCache = ref.watch(usingCachedDataProvider);
    final isOnline = ref.watch(isOnlineProvider).value ?? true;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (usingMock)
              MaterialBanner(
                content: const Text(
                  'Сервер недоступен — показаны демо-данные (API_FALLBACK_MOCK).',
                ),
                leading: const Icon(Icons.info_outline),
                actions: [
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(placesCatalogSyncProvider),
                    child: const Text('Повторить'),
                  ),
                ],
              )
            else if (usingCache || !isOnline)
              MaterialBanner(
                content: const Text(
                  'Нет сети или сервер недоступен — показаны сохранённые места.',
                ),
                leading: const Icon(Icons.cloud_off_outlined),
                actions: [
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(placesCatalogSyncProvider),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                'Петербург: интересные места',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            PlacesSearchBar(
              readOnly: true,
              onTap: () => context.push('/places/search'),
              onFilterTap: () => context.push('/places/categories'),
            ),
            Expanded(
              child: placesAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => AsyncErrorView(
                  message: e.toString().replaceFirst('Exception: ', ''),
                  onRetry: () =>
                      ref.invalidate(placesCatalogSyncProvider),
                ),
                data: (places) {
                  if (places.isEmpty) {
                    final hasFilter = ref
                            .watch(selectedCategoriesProvider)
                            .isNotEmpty ||
                        ref.watch(debouncedSearchQueryProvider).trim().isNotEmpty;
                    if (hasFilter) {
                      return const EmptyState(
                        icon: Icons.place_outlined,
                        title: 'Места не найдены',
                        subtitle: 'Измените фильтры по категориям.',
                      );
                    }
                    return const EmptyState(
                      icon: Icons.cloud_off_outlined,
                      title: 'Нет доступа к серверу',
                      subtitle:
                          'Запустите бекенд :8888, обновите список (потяните вниз).',
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(placesCatalogSyncProvider);
                      await ref.read(placesCatalogSyncProvider.future);
                    },
                    child: ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: places.length,
                      itemBuilder: (context, index) {
                        final place = places[index];
                        return PlaceCard(
                          place: place,
                          isFavorite: favorites.contains(place.id),
                          onTap: () => context.push('/places/${place.id}'),
                          onFavoriteToggle: () => ref
                              .read(favoritesRepositoryProvider)
                              .toggle(place.id),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
