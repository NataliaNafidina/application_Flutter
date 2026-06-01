import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'failure.dart';
import 'result.dart';

typedef AsyncValueGetter<T> = Future<T> Function();

/// Базовая обработка ошибок сети для репозиториев (ЛР4).
abstract class BaseRepository {
  @protected
  Future<Result<T>> makeApiCall<T>(AsyncValueGetter<T> call) async {
    try {
      final data = await call();
      return ResultOk(data);
    } on DioException catch (e, s) {
      return ResultFailed(_mapDioException(e), s);
    } on Object catch (e, s) {
      return ResultFailed(UnknownFailure(message: e.toString()), s);
    }
  }

  Failure _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerNotRespondingFailure();
      case DioExceptionType.connectionError:
        return const NoNetworkFailure();
      case DioExceptionType.badResponse:
        final status = e.response?.statusCode;
        if (status == 400) {
          return BadRequestFailure(
            message: e.response?.statusMessage,
          );
        }
        if (status == 404) {
          return const NotFoundFailure();
        }
        if (status == 502 || status == 503 || status == 504) {
          return ServerUnavailableFailure(
            message: status == 502
                ? 'Тестовый сервер Surf недоступен (502). '
                    'Запустите локальный бекенд или выполните flutter run без API_BASE_URL.'
                : 'Сервер временно недоступен ($status). Попробуйте позже.',
          );
        }
        if (status != null && status >= 500) {
          return const InternalServerFailure();
        }
        return UnknownFailure(
          message: e.message ?? 'Ошибка сети (${status ?? '?'})',
        );
      default:
        return UnknownFailure(message: e.message ?? e.toString());
    }
  }
}
