import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryMock implements FavoritesRepository {
  final Set<String> _ids = {'1'};

  @override
  Set<String> get favoriteIds => Set.unmodifiable(_ids);

  @override
  bool isFavorite(String placeId) => _ids.contains(placeId);

  @override
  void remove(String placeId) => _ids.remove(placeId);

  @override
  void toggle(String placeId) {
    if (_ids.contains(placeId)) {
      _ids.remove(placeId);
    } else {
      _ids.add(placeId);
    }
  }
}
