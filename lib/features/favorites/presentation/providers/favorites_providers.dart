import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/favorites_repository_mock.dart';
import '../../domain/repositories/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryMock();
});

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);

class FavoritesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    return ref.read(favoritesRepositoryProvider).favoriteIds;
  }

  bool isFavorite(String placeId) => state.contains(placeId);

  void toggle(String placeId) {
    ref.read(favoritesRepositoryProvider).toggle(placeId);
    state = ref.read(favoritesRepositoryProvider).favoriteIds;
  }

  void remove(String placeId) {
    ref.read(favoritesRepositoryProvider).remove(placeId);
    state = ref.read(favoritesRepositoryProvider).favoriteIds;
  }
}
