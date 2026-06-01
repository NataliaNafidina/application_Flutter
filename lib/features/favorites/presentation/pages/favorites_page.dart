import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../places/presentation/pages/place_details_page.dart';
import '../../../places/presentation/providers/places_providers.dart';
import '../../../places/presentation/widgets/place_card.dart';
import '../providers/favorites_providers.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoritePlacesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                'Избранное',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Expanded(
              child: favoritesAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Ошибка: $e')),
                data: (places) {
                  if (places.isEmpty) {
                    return const EmptyState(
                      icon: Icons.favorite_border,
                      title: 'В избранном пока пусто',
                      subtitle:
                          'Добавляйте места, нажимая ♥ на карточках в списке.',
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: places.length,
                    itemBuilder: (context, index) {
                      final place = places[index];
                      return PlaceCard(
                        place: place,
                        isFavorite: true,
                        showRemove: true,
                        onTap: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                PlaceDetailsPage(placeId: place.id),
                          ),
                        ),
                        onFavoriteToggle: () {},
                        onRemove: () => ref
                            .read(favoritesProvider.notifier)
                            .remove(place.id),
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
}
