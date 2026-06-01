import '../entities/category.dart';
import '../entities/place.dart';
import '../places_filter.dart';

abstract class PlacesRepository {
  /// Синхронизация каталога с API → локальная БД.
  Future<void> syncCatalog();

  /// Поток мест из Drift (offline-first UI).
  Stream<List<Place>> watchPlaces({PlacesFilter? filter});

  Future<Place?> getPlaceById(String id);

  Future<List<Category>> getCategories();

  Future<int> cachedPlacesCount();
}
