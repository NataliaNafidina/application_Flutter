import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryMock implements FavoritesRepository {
  FavoritesRepositoryMock([Set<String>? initial]) : _ids = {...?initial};

  final Set<String> _ids;

  @override
  Stream<Set<String>> watchFavoriteIds() async* {
    yield Set.unmodifiable(_ids);
  }

  @override
  Future<void> remove(String placeId) async {
    _ids.remove(placeId);
  }

  @override
  Future<void> toggle(String placeId) async {
    if (_ids.contains(placeId)) {
      _ids.remove(placeId);
    } else {
      _ids.add(placeId);
    }
  }
}
