import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/repositories/places_repository_mock.dart';
import '../../../favorites/presentation/providers/favorites_providers.dart';
import '../providers/places_providers.dart';
import '../widgets/place_image.dart';

class PlaceDetailsPage extends ConsumerWidget {
  const PlaceDetailsPage({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placeAsync = ref.watch(placeDetailsProvider(placeId));
    final favorites = ref.watch(favoritesProvider);
    final isFavorite = favorites.contains(placeId);

    return Scaffold(
      body: placeAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Ошибка: $e')),
        data: (place) {
          if (place == null) {
            return const Center(child: Text('Место не найдено'));
          }
          final category =
              PlacesRepositoryMock.categoryById(place.categoryId);
          final categoryLabel = category?.name.toLowerCase() ?? '';

          return Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Stack(
                      children: [
                        PlaceImage(imageUrl: place.imageUrl, height: 380),
                        Positioned(
                          top: MediaQuery.paddingOf(context).top + 8,
                          left: 8,
                          child: CircleAvatar(
                            backgroundColor: Colors.black26,
                            child: IconButton(
                              onPressed: () => context.pop(),
                              icon: const Icon(
                                Icons.chevron_left,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 24, 22, 100),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            place.name,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            categoryLabel,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 18),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppColors.darkBgElevated
                                  : AppColors.bgSearch,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '📍 ${place.address}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.accentDark),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            place.fullDescription,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Material(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: InkWell(
                    onTap: () =>
                        ref.read(favoritesProvider.notifier).toggle(placeId),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.redAccent : null,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isFavorite ? 'В избранном' : 'В избранное',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
