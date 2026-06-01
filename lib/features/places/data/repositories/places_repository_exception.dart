import '../../../../core/data/failure.dart';

class PlacesRepositoryException implements Exception {
  PlacesRepositoryException(this.failure);

  final Failure failure;

  String get message => failure.message;

  @override
  String toString() => message;
}
