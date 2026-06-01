import 'dart:io';

import 'package:flutter/foundation.dart';

/// Эндпоинты учебного API (ЛР4, surfstudio/flutter-course-backend).
abstract final class ApiUrls {
  /// Локальный сервер: `http://localhost:8888`.
  /// На эмуляторе Android — `10.0.2.2`.
  /// Публичный стенд: `https://test-backend-flutter.surfstudio.ru`.
  static String get baseUrl {
    const fromEnv = String.fromEnvironment('API_BASE_URL');
    if (fromEnv.isNotEmpty) return fromEnv;
    if (kIsWeb) return 'http://localhost:8888';
    if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:8888';
    return 'http://localhost:8888';
  }

  static const places = '/place';
  static const filteredPlaces = '/filtered_places';
  static String placeDetails(int placeId) => '/place/$placeId';

  const ApiUrls._();
}
