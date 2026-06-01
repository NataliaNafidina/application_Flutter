/// Ошибка сетевого/репозиторного слоя (ЛР4).
sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class NoNetworkFailure extends Failure {
  const NoNetworkFailure() : super('Нет подключения к интернету');
}

final class ServerNotRespondingFailure extends Failure {
  const ServerNotRespondingFailure()
      : super('Сервер не отвечает. Попробуйте позже');
}

final class BadRequestFailure extends Failure {
  const BadRequestFailure({String? message})
      : super(message ?? 'Некорректный запрос');
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure() : super('Место не найдено');
}

final class InternalServerFailure extends Failure {
  const InternalServerFailure()
      : super('Ошибка сервера. Попробуйте позже');
}

/// Сервер недоступен (502/503/504) или не запущен локально.
final class ServerUnavailableFailure extends Failure {
  const ServerUnavailableFailure({String? message})
      : super(
          message ??
              'Сервер недоступен. Запустите бекенд на порту 8888 '
              'или уберите API_BASE_URL из команды запуска.',
        );
}

final class UnknownFailure extends Failure {
  const UnknownFailure({required String message}) : super(message);
}
