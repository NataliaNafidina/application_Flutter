import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/places/data/api/places_api_client.dart';
import '../../features/places/data/repositories/places_repository_impl.dart';
import '../../features/places/domain/repositories/places_repository.dart';
import '../network/api_urls.dart';
import '../network/app_dio_configurator.dart';
import 'database_providers.dart';

final dioProvider = Provider<Dio>((ref) {
  final interceptors = <Interceptor>[
    if (kDebugMode)
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
  ];

  return AppDioConfigurator().create(
    interceptors: interceptors,
    url: ApiUrls.baseUrl,
  );
});

final placesApiClientProvider = Provider<PlacesApiClient>((ref) {
  return PlacesApiClient(ref.watch(dioProvider));
});

/// Демо-данные подставлены (только при API_FALLBACK_MOCK).
final usingMockFallbackProvider = StateProvider<bool>((ref) => false);

/// Показан кэш из БД, API недоступен.
final usingCachedDataProvider = StateProvider<bool>((ref) => false);

final placesRepositoryProvider = Provider<PlacesRepository>((ref) {
  return PlacesRepositoryImpl(
    apiClient: ref.watch(placesApiClientProvider),
    placesDao: ref.watch(placesDaoProvider),
    onFallbackToMock: (message) {
      ref.read(usingMockFallbackProvider.notifier).state = true;
      ref.read(usingCachedDataProvider.notifier).state = false;
      if (kDebugMode) {
        debugPrint('[Places] API недоступен, демо-данные: $message');
      }
    },
    onRemoteSuccess: () {
      ref.read(usingMockFallbackProvider.notifier).state = false;
      ref.read(usingCachedDataProvider.notifier).state = false;
    },
    onUsingCachedData: () {
      ref.read(usingMockFallbackProvider.notifier).state = false;
      ref.read(usingCachedDataProvider.notifier).state = true;
    },
  );
});
