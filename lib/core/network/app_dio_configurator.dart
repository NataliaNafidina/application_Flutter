import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

/// Конфигурация HTTP-клиента Dio (ЛР4).
class AppDioConfigurator {
  const AppDioConfigurator();

  Dio create({
    required Iterable<Interceptor> interceptors,
    required String url,
    String? proxyUrl,
  }) {
    const timeout = Duration(seconds: 30);

    final dio = Dio(
      BaseOptions(
        baseUrl: url,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        headers: {HttpHeaders.acceptHeader: 'application/json'},
      ),
    );

    if (!kIsWeb && dio.httpClientAdapter is IOHttpClientAdapter) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        if (proxyUrl != null && proxyUrl.isNotEmpty) {
          client.findProxy = (uri) => 'PROXY $proxyUrl';
          client.badCertificateCallback = (cert, host, port) => true;
        }
        return client;
      };
    }

    dio.interceptors.addAll(interceptors);
    return dio;
  }
}
