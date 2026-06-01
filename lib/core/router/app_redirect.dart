/// Логика redirect для go_router (вынесена для unit-тестов).
String? appRedirect({
  required bool onboardingCompleted,
  required String matchedLocation,
}) {
  final location = matchedLocation.isEmpty ? '/' : matchedLocation;

  if (location == '/') {
    return onboardingCompleted ? '/places' : '/onboarding';
  }

  if (!onboardingCompleted && !location.startsWith('/onboarding')) {
    return '/onboarding';
  }

  return null;
}

/// Парсинг id места из пути `/places/:id`.
String? parsePlaceIdFromPath(String path) {
  final normalized = path.endsWith('/') && path.length > 1
      ? path.substring(0, path.length - 1)
      : path;
  final match = RegExp(r'^/places/([^/]+)$').firstMatch(normalized);
  final id = match?.group(1);
  if (id == null ||
      id == 'search' ||
      id == 'categories') {
    return null;
  }
  return id;
}
