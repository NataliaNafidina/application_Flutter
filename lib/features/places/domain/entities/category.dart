import 'package:flutter/material.dart';

/// Справочник категорий (9 шт.) — [.pldf/data-model.md](.pldf/data-model.md).
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.iconKey,
  });

  final String id;
  final String name;
  final String iconKey;

  IconData get icon => categoryIconForKey(iconKey);

  static IconData categoryIconForKey(String iconKey) {
    return switch (iconKey) {
      'temple' => Icons.church_outlined,
      'monument' => Icons.account_balance_outlined,
      'park' => Icons.park_outlined,
      'theater' => Icons.theater_comedy_outlined,
      'museum' => Icons.museum_outlined,
      'hotel' => Icons.hotel_outlined,
      'restaurant' => Icons.restaurant_outlined,
      'cafe' => Icons.local_cafe_outlined,
      'special' => Icons.auto_awesome_outlined,
      _ => Icons.place_outlined,
    };
  }
}
