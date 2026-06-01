import 'package:flutter/foundation.dart' hide Category;

import '../../../../core/data/base_repository.dart';
import '../../../../core/data/failure.dart';
import '../../../../core/data/result.dart';
import '../../../../core/database/daos/places_dao.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/place.dart';
import '../../domain/places_filter.dart';
import '../../domain/repositories/places_repository.dart';
import '../api/places_api_client.dart';
import '../catalog/places_catalog.dart';
import '../mappers/place_mapper.dart';
import 'places_repository_exception.dart';
import 'places_repository_mock.dart';

/// Offline-first: UI читает Drift; при online — sync с API.
class PlacesRepositoryImpl extends BaseRepository implements PlacesRepository {
  PlacesRepositoryImpl({
    required PlacesApiClient apiClient,
    required PlacesDao placesDao,
    PlaceMapper mapper = const PlaceMapper(),
    PlacesRepositoryMock? mockForTests,
    this.onFallbackToMock,
    this.onRemoteSuccess,
    this.onUsingCachedData,
    bool? enableMockFallback,
  })  : _apiClient = apiClient,
        _dao = placesDao,
        _mapper = mapper,
        _mock = mockForTests ?? PlacesRepositoryMock(),
        _enableMockFallback = enableMockFallback ?? _defaultMockFallback;

  final PlacesApiClient _apiClient;
  final PlacesDao _dao;
  final PlaceMapper _mapper;
  final PlacesRepositoryMock _mock;
  final bool _enableMockFallback;
  final void Function(String message)? onFallbackToMock;
  final VoidCallback? onRemoteSuccess;
  final void Function()? onUsingCachedData;

  /// Только с явным флагом — иначе при пустом кэше показываем ошибку сервера.
  static bool get _defaultMockFallback {
    return const bool.fromEnvironment('API_FALLBACK_MOCK');
  }

  @override
  Future<List<Category>> getCategories() async {
    return PlacesCatalog.categories;
  }

  @override
  Future<int> cachedPlacesCount() => _dao.countPlaces();

  @override
  Stream<List<Place>> watchPlaces({PlacesFilter? filter}) {
    return _dao.watchPlaces(filter: filter);
  }

  @override
  Future<void> syncCatalog() async {
    final cachedCount = await _dao.countPlaces();

    final result = await makeApiCall(() async {
      final dtos = await _apiClient.getPlaces();
      return _mapper.toEntities(dtos);
    });

    switch (result) {
      case ResultOk(:final data):
        await _dao.replaceAllPlaces(data);
        onRemoteSuccess?.call();
        return;
      case ResultFailed(:final failure):
        if (cachedCount > 0) {
          onUsingCachedData?.call();
          return;
        }
        if (_enableMockFallback && _shouldFallback(failure)) {
          final mockPlaces = await _mock.getPlaces();
          await _dao.replaceAllPlaces(mockPlaces);
          onFallbackToMock?.call(failure.message);
          return;
        }
        throw PlacesRepositoryException(failure);
    }
  }

  @override
  Future<Place?> getPlaceById(String id) async {
    final local = await _dao.getPlaceById(id);
    if (local != null) return local;

    final parsedId = int.tryParse(id);
    if (parsedId == null) return null;

    final result = await makeApiCall(() async {
      final dto = await _apiClient.getPlaceDetails(parsedId);
      return _mapper.toEntity(dto);
    });

    switch (result) {
      case ResultOk(:final data):
        await _dao.upsertPlaces([data]);
        onRemoteSuccess?.call();
        return data;
      case ResultFailed(:final failure):
        if (failure is NotFoundFailure) return null;
        if (await _dao.countPlaces() > 0) {
          onUsingCachedData?.call();
          return null;
        }
        if (_enableMockFallback && _shouldFallback(failure)) {
          onFallbackToMock?.call(failure.message);
          return _mock.getPlaceById(id);
        }
        throw PlacesRepositoryException(failure);
    }
  }

  bool _shouldFallback(Failure failure) {
    return failure is NoNetworkFailure ||
        failure is ServerNotRespondingFailure ||
        failure is ServerUnavailableFailure ||
        failure is InternalServerFailure;
  }
}
