import '../../../../core/database/daos/favorites_dao.dart';
import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._dao);

  final FavoritesDao _dao;

  @override
  Stream<Set<String>> watchFavoriteIds() => _dao.watchFavoriteIds();

  @override
  Future<void> toggle(String placeId) async {
    if (await _dao.isFavorite(placeId)) {
      await _dao.removeFavorite(placeId);
    } else {
      await _dao.addFavorite(placeId);
    }
  }

  @override
  Future<void> remove(String placeId) => _dao.removeFavorite(placeId);
}
