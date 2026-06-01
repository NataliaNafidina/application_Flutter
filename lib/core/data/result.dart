import 'failure.dart';

/// Результат операции репозитория (ЛР4).
sealed class Result<T> {
  const Result();
}

final class ResultOk<T> extends Result<T> {
  const ResultOk(this.data);

  final T data;
}

final class ResultFailed<T> extends Result<T> {
  const ResultFailed(this.failure, [this.stackTrace]);

  final Failure failure;
  final StackTrace? stackTrace;
}
