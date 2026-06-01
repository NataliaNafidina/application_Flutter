import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:nafidina_navigator/core/database/app_database.dart';
import 'package:nafidina_navigator/features/places/data/api/places_api_client.dart';
import 'package:nafidina_navigator/features/places/data/repositories/places_repository_exception.dart';
import 'package:nafidina_navigator/features/places/data/repositories/places_repository_impl.dart';

import '../helpers/test_data.dart';
import 'places_repository_test.mocks.dart';

@GenerateMocks([PlacesApiClient])
void main() {
  late MockPlacesApiClient mockApiClient;
  late AppDatabase db;
  late PlacesRepositoryImpl repository;

  setUp(() {
    mockApiClient = MockPlacesApiClient();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = PlacesRepositoryImpl(
      apiClient: mockApiClient,
      placesDao: db.placesDao,
      enableMockFallback: false,
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('PlacesRepositoryImpl', () {
    test('syncCatalog сохраняет места при успешном ответе API', () async {
      when(mockApiClient.getPlaces()).thenAnswer((_) async => [testPlaceDto]);

      await repository.syncCatalog();

      expect(await db.placesDao.countPlaces(), 1);
      final place = await db.placesDao.getPlaceById('1');
      expect(place?.name, testPlaceDto.name);
      verify(mockApiClient.getPlaces()).called(1);
    });

    test('syncCatalog бросает исключение если API недоступен и кэш пуст', () async {
      when(mockApiClient.getPlaces()).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/place'),
          type: DioExceptionType.connectionError,
        ),
      );

      expect(
        () => repository.syncCatalog(),
        throwsA(isA<PlacesRepositoryException>()),
      );
      expect(await db.placesDao.countPlaces(), 0);
    });

    test('syncCatalog оставляет кэш при ошибке API если данные уже есть', () async {
      when(mockApiClient.getPlaces()).thenAnswer((_) async => [testPlaceDto]);
      await repository.syncCatalog();

      when(mockApiClient.getPlaces()).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/place'),
          type: DioExceptionType.connectionError,
        ),
      );

      await repository.syncCatalog();

      expect(await db.placesDao.countPlaces(), 1);
    });

    test('watchPlaces отдаёт данные из локальной БД', () async {
      when(mockApiClient.getPlaces()).thenAnswer((_) async => [testPlaceDto]);
      await repository.syncCatalog();

      final places = await repository.watchPlaces().first;
      expect(places, hasLength(1));
      expect(places.first.name, testPlaceDto.name);
    });
  });
}
