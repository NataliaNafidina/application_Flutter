import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_providers.dart';
import '../../../../core/providers/network_providers.dart';
import '../../../../core/storage/storage_providers.dart';
import '../../data/catalog/places_catalog.dart';
import '../../data/repositories/places_repository_exception.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/place.dart';
import '../../domain/places_filter.dart';

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.watch(placesRepositoryProvider).getCategories();
});

class SelectedCategoriesNotifier extends StateNotifier<Set<String>> {
  SelectedCategoriesNotifier(this._ref) : super({}) {
    _loadFromStorage();
  }

  final Ref _ref;

  Future<void> _loadFromStorage() async {
    final saved =
        await _ref.read(filterStorageProvider).loadSelectedCategoryIds();
    state = Set<String>.from(saved);
  }

  Future<void> updateSelection(Set<String> ids) async {
    state = Set<String>.from(ids);
    await _ref.read(filterStorageProvider).saveSelectedCategoryIds(state);
  }

  Future<void> clearAll() async {
    state = {};
    await _ref.read(filterStorageProvider).clearAll();
  }
}

final selectedCategoriesProvider =
    StateNotifierProvider<SelectedCategoriesNotifier, Set<String>>((ref) {
  return SelectedCategoriesNotifier(ref);
});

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
        final trimmed = next.trim();
        if (trimmed.length >= 2) {
          unawaited(
            _ref.read(historySearchDaoProvider).addQuery(trimmed),
          );
        }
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

PlacesFilter _buildFilter(Ref ref) {
  final query = ref.watch(debouncedSearchQueryProvider).trim();
  final selected = ref.watch(selectedCategoriesProvider);

  return PlacesFilter(
    nameFilter: query.isEmpty ? null : query,
    typeFilter: selected.isEmpty ? null : selected,
  );
}

/// Синхронизация каталога с API (invalidate для повтора).
final placesCatalogSyncProvider = FutureProvider<void>((ref) async {
  ref.read(usingMockFallbackProvider.notifier).state = false;
  ref.read(usingCachedDataProvider.notifier).state = false;
  await ref.read(placesRepositoryProvider).syncCatalog();
});

final placesStreamProvider = StreamProvider<List<Place>>((ref) {
  unawaited(ref.watch(placesCatalogSyncProvider.future));
  final filter = _buildFilter(ref);
  return ref.read(placesRepositoryProvider).watchPlaces(
        filter: filter.isActive ? filter : null,
      );
});

final placesListProvider = Provider<AsyncValue<List<Place>>>((ref) {
  final sync = ref.watch(placesCatalogSyncProvider);
  final places = ref.watch(placesStreamProvider);

  if (sync.isLoading && !places.hasValue) {
    return const AsyncLoading();
  }

  if (sync.hasError) {
    final err = sync.error!;
    final message = err is PlacesRepositoryException
        ? err.message
        : err.toString().replaceFirst('Exception: ', '');
    if (!places.hasValue || (places.value?.isEmpty ?? true)) {
      return AsyncError(message, sync.stackTrace ?? StackTrace.current);
    }
  }

  return places;
});

final searchResultsProvider = Provider<AsyncValue<List<Place>>>((ref) {
  return ref.watch(placesListProvider);
});

final placeDetailsProvider =
    FutureProvider.family<Place?, String>((ref, id) async {
  try {
    return await ref.watch(placesRepositoryProvider).getPlaceById(id);
  } on PlacesRepositoryException catch (e) {
    throw Exception(e.message);
  }
});

final categoryByIdProvider =
    Provider.family<Category?, String>((ref, categoryId) {
  return PlacesCatalog.categoryById(categoryId);
});

final favoritePlacesProvider = StreamProvider<List<Place>>((ref) {
  return ref.watch(favoritesDaoProvider).watchFavoritePlaces();
});
