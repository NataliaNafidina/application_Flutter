import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/features/places/data/catalog/places_catalog.dart';
import 'package:nafidina_navigator/features/places/data/repositories/places_repository_mock.dart';
import 'package:nafidina_navigator/features/places/domain/entities/place.dart';

void main() {
  group('PlacesRepositoryMock', () {
    final repository = PlacesRepositoryMock();

    test('returns 9 categories from data model', () async {
      final categories = await repository.getCategories();
      expect(categories.length, 9);
      expect(categories.map((c) => c.id).toSet().length, 9);
    });

    test('returns 6 Saint Petersburg landmarks', () async {
      final places = await repository.getPlaces();
      expect(places.length, 6);
      expect(
        places.map((p) => p.name).toSet(),
        containsAll([
          'Государственный Эрмитаж',
          'Невский проспект',
          'Петропавловская крепость',
          'Мариинский театр',
          'Казанский собор',
          'Храм Спаса на Крови',
        ]),
      );
    });

    test('place entities have required fields without rating', () async {
      final places = await repository.getPlaces();
      for (final Place place in places) {
        expect(place.id, isNotEmpty);
        expect(place.name, isNotEmpty);
        expect(place.categoryId, isNotEmpty);
        expect(place.shortDescription, isNotEmpty);
        expect(place.fullDescription, isNotEmpty);
        expect(place.address, isNotEmpty);
        expect(place.imageUrls.length, 3);
        expect(place.coverImageUrl, isNotNull);
        expect(
          PlacesCatalog.categoryById(place.categoryId),
          isNotNull,
          reason: 'categoryId must reference seed category',
        );
      }
    });

    test('getPlaceById returns matching place', () async {
      final places = await repository.getPlaces();
      final first = places.first;
      final loaded = await repository.getPlaceById(first.id);
      expect(loaded?.id, first.id);
      expect(loaded?.name, first.name);
    });
  });
}
