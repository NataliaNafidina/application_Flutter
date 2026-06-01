import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../favorites/presentation/providers/favorites_providers.dart';
import '../providers/places_providers.dart';
import '../widgets/place_card.dart';
import '../widgets/places_search_bar.dart';
import 'categories_page.dart';
import 'place_details_page.dart';
import 'places_search_page.dart';

class PlacesListPage extends ConsumerWidget {
  const PlacesListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placesAsync = ref.watch(placesListProvider);
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                'Список интересных мест',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            PlacesSearchBar(
              readOnly: true,
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => const PlacesSearchPage(),
                ),
              ),
              onFilterTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => const CategoriesPage(),
                ),
              ),
            ),
            Expanded(
              child: placesAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Ошибка: $e')),
                data: (places) {
                  if (places.isEmpty) {
                    return const EmptyState(
                      icon: Icons.place_outlined,
                      title: 'Места не найдены',
                      subtitle: 'Измените фильтры по категориям.',
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: places.length,
                    itemBuilder: (context, index) {
                      final place = places[index];
                      return PlaceCard(
                        place: place,
                        isFavorite: favorites.contains(place.id),
                        onTap: () => _openDetails(context, place.id),
                        onFavoriteToggle: () => ref
                            .read(favoritesProvider.notifier)
                            .toggle(place.id),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDetails(BuildContext context, String placeId) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => PlaceDetailsPage(placeId: placeId),
      ),
    );
  }
}
