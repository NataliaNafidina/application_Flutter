abstract class FavoritesRepository {
  Stream<Set<String>> watchFavoriteIds();

  Future<void> toggle(String placeId);

  Future<void> remove(String placeId);
}
