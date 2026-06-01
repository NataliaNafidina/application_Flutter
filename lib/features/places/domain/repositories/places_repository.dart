import '../entities/category.dart';
import '../entities/place.dart';

abstract class PlacesRepository {
  Future<List<Place>> getPlaces();

  Future<Place?> getPlaceById(String id);

  Future<List<Category>> getCategories();
}
