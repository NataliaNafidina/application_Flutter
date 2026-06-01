import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_providers.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../domain/repositories/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl(ref.watch(favoritesDaoProvider));
});

final favoritesIdsProvider = StreamProvider<Set<String>>((ref) {
  return ref.watch(favoritesRepositoryProvider).watchFavoriteIds();
});
