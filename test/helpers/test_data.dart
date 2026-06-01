import 'package:nafidina_navigator/features/places/data/dto/place_dto.dart';
import 'package:nafidina_navigator/features/places/domain/entities/place.dart';

const testPlaceDto = PlaceDto(
  id: 1,
  name: 'Тестовое место',
  description: 'Полное описание тестового места для unit-тестов.',
  placeType: 'museum',
  images: ['https://example.com/photo.jpg'],
  lat: 59.93,
  lon: 30.31,
);

const testPlace = Place(
  id: '1',
  name: 'Тестовое место',
  categoryId: 'museum',
  shortDescription: 'Краткое описание',
  fullDescription: 'Полное описание тестового места для unit-тестов.',
  address: 'Санкт-Петербург',
  imageUrls: ['https://example.com/photo.jpg'],
);
