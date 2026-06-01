import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../favorites/presentation/providers/favorites_providers.dart';
import '../../data/repositories/places_repository_mock.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/place.dart';
import '../../domain/repositories/places_repository.dart';

final placesRepositoryProvider = Provider<PlacesRepository>((ref) {
  return PlacesRepositoryMock();
});

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.watch(placesRepositoryProvider).getCategories();
});

final allPlacesProvider = FutureProvider<List<Place>>((ref) async {
  return ref.watch(placesRepositoryProvider).getPlaces();
});

final selectedCategoriesProvider =
    StateProvider<Set<String>>((ref) => <String>{});

final searchQueryProvider = StateProvider<String>((ref) => '');

final debouncedSearchQueryProvider =
    StateNotifierProvider<DebouncedSearchQueryNotifier, String>((ref) {
  return DebouncedSearchQueryNotifier(ref);
});

class DebouncedSearchQueryNotifier extends StateNotifier<String> {
  DebouncedSearchQueryNotifier(this._ref) : super('') {
    _ref.listen(searchQueryProvider, (previous, next) {
      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 300), () {
        state = next;
      });
    });
  }

  final Ref _ref;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final placesListProvider = Provider<AsyncValue<List<Place>>>((ref) {
  final placesAsync = ref.watch(allPlacesProvider);
  final selected = ref.watch(selectedCategoriesProvider);

  return placesAsync.whenData((places) {
    if (selected.isEmpty) return places;
    return places.where((p) => selected.contains(p.categoryId)).toList();
  });
});

final searchResultsProvider = Provider<AsyncValue<List<Place>>>((ref) {
  final placesAsync = ref.watch(allPlacesProvider);
  final query = ref.watch(debouncedSearchQueryProvider).trim().toLowerCase();
  final selected = ref.watch(selectedCategoriesProvider);

  return placesAsync.whenData((places) {
    var result = places;
    if (selected.isNotEmpty) {
      result =
          result.where((p) => selected.contains(p.categoryId)).toList();
    }
    if (query.isEmpty) return result;
    return result
        .where(
          (p) =>
              p.name.toLowerCase().contains(query) ||
              p.shortDescription.toLowerCase().contains(query) ||
              p.address.toLowerCase().contains(query),
        )
        .toList();
  });
});

final placeDetailsProvider =
    FutureProvider.family<Place?, String>((ref, id) async {
  return ref.watch(placesRepositoryProvider).getPlaceById(id);
});

/// Категория по id для отображения на UI.
final categoryByIdProvider =
    Provider.family<Category?, String>((ref, categoryId) {
  return PlacesRepositoryMock.categoryById(categoryId);
});

/// Места в избранном с данными каталога.
final favoritePlacesProvider = Provider<AsyncValue<List<Place>>>((ref) {
  final placesAsync = ref.watch(allPlacesProvider);
  final favorites = ref.watch(favoritesProvider);

  return placesAsync.whenData((places) {
    return places.where((p) => favorites.contains(p.id)).toList();
  });
});
