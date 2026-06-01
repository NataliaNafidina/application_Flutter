import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'filter_storage.dart';
import 'shared_preferences_provider.dart';
import 'theme_mode_storage.dart';

final themeModeStorageProvider = Provider<ThemeModeStorage>((ref) {
  return ThemeModeStorage(ref.watch(sharedPreferencesProvider));
});

final filterStorageProvider = Provider<FilterStorage>((ref) {
  return FilterStorage(ref.watch(sharedPreferencesProvider));
});
