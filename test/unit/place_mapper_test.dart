import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/features/places/data/dto/place_dto.dart';
import 'package:nafidina_navigator/features/places/data/mappers/place_mapper.dart';

void main() {
  const mapper = PlaceMapper();

  test('maps PlaceDto to domain Place', () {
    const dto = PlaceDto(
      id: 42,
      name: 'Эрмитаж',
      description: 'Крупный музей в центре города',
      placeType: 'museum',
      images: ['https://example.com/1.jpg'],
      lat: 59.9398,
      lon: 30.3146,
    );

    final place = mapper.toEntity(dto);

    expect(place.id, '42');
    expect(place.name, 'Эрмитаж');
    expect(place.categoryId, 'museum');
    expect(place.imageUrls, ['https://example.com/1.jpg']);
    expect(place.shortDescription, dto.description);
  });

  test('maps theatre API type to theater category id', () {
    const dto = PlaceDto(
      id: 1,
      name: 'Театр',
      description: 'Описание',
      placeType: 'theatre',
      images: [],
      lat: 0,
      lon: 0,
    );

    expect(mapper.toEntity(dto).categoryId, 'theater');
  });
}
