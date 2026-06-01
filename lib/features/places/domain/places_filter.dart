/// Параметры фильтра каталога для API.
class PlacesFilter {
  const PlacesFilter({
    this.nameFilter,
    this.typeFilter,
  });

  final String? nameFilter;
  final Set<String>? typeFilter;

  bool get isActive {
    final hasName = nameFilter != null && nameFilter!.trim().isNotEmpty;
    final hasTypes = typeFilter != null && typeFilter!.isNotEmpty;
    return hasName || hasTypes;
  }
}
