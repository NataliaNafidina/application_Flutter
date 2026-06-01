import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../constants/prefs_keys.dart';

/// Сохранение выбранных категорий-фильтров между сессиями.
class FilterStorage {
  FilterStorage(this._prefs);

  final SharedPreferences _prefs;

  Future<Set<String>> loadSelectedCategoryIds() async {
    final raw = _prefs.getString(PrefsKeys.filterCategoryIds);
    if (raw == null || raw.isEmpty) return {};
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list.map((e) => e.toString()).toSet();
    } catch (_) {
      return {};
    }
  }

  Future<void> saveSelectedCategoryIds(Set<String> ids) async {
    final list = ids.toList()..sort();
    await _prefs.setString(PrefsKeys.filterCategoryIds, jsonEncode(list));
  }

  Future<void> clearAll() async {
    await _prefs.remove(PrefsKeys.filterCategoryIds);
  }
}
