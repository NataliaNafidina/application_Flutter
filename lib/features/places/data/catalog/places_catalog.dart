import '../../domain/entities/category.dart';

/// Справочник категорий UI (совпадает с `PlaceType` на бекенде).
abstract final class PlacesCatalog {
  static const List<Category> categories = [
    Category(id: 'temple', name: 'Храм', iconKey: 'temple'),
    Category(id: 'monument', name: 'Памятник', iconKey: 'monument'),
    Category(id: 'park', name: 'Парк', iconKey: 'park'),
    Category(id: 'theater', name: 'Театр', iconKey: 'theater'),
    Category(id: 'museum', name: 'Музей', iconKey: 'museum'),
    Category(id: 'hotel', name: 'Отель', iconKey: 'hotel'),
    Category(id: 'restaurant', name: 'Ресторан', iconKey: 'restaurant'),
    Category(id: 'cafe', name: 'Кафе', iconKey: 'cafe'),
    Category(id: 'special', name: 'Особое место', iconKey: 'special'),
  ];

  static Category? categoryById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  /// id категории в UI → значение `placeType` / `typeFilter` на API.
  static String toApiPlaceType(String categoryId) {
    return switch (categoryId) {
      'theater' => 'theatre',
      'special' => 'other',
      _ => categoryId,
    };
  }

  /// `placeType` с API → id категории в UI.
  static String fromApiPlaceType(String apiType) {
    return switch (apiType) {
      'theatre' => 'theater',
      'other' => 'special',
      _ => apiType,
    };
  }
}
