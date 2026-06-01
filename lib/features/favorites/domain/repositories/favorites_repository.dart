abstract class FavoritesRepository {
  Set<String> get favoriteIds;

  bool isFavorite(String placeId);

  void toggle(String placeId);

  void remove(String placeId);
}
