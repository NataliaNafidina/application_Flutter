import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/storage/filter_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('saves and loads category filter ids', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = FilterStorage(prefs);

    await storage.saveSelectedCategoryIds({'museum', 'temple'});
    final loaded = await storage.loadSelectedCategoryIds();

    expect(loaded, {'museum', 'temple'});
  });

  test('clearAll removes saved filters', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = FilterStorage(prefs);

    await storage.saveSelectedCategoryIds({'park'});
    await storage.clearAll();

    expect(await storage.loadSelectedCategoryIds(), isEmpty);
  });
}
