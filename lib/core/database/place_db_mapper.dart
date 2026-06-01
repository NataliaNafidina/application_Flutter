import 'dart:convert';

import 'package:drift/drift.dart';

import '../../features/places/domain/entities/place.dart' as domain;
import 'app_database.dart';

abstract final class PlaceDbMapper {
  static domain.Place toDomain(PlaceEntry row) {
    final urls = _decodeUrls(row.imageUrlsJson);
    return domain.Place(
      id: row.id,
      name: row.name,
      categoryId: row.categoryId,
      shortDescription: row.shortDescription,
      fullDescription: row.fullDescription,
      address: row.address,
      imageUrls: urls,
    );
  }

  static PlaceEntriesCompanion fromDomain(domain.Place place, {int? updatedAt}) {
    return PlaceEntriesCompanion.insert(
      id: place.id,
      name: place.name,
      categoryId: place.categoryId,
      shortDescription: place.shortDescription,
      fullDescription: place.fullDescription,
      address: place.address,
      imageUrlsJson: Value(jsonEncode(place.imageUrls)),
      updatedAt: updatedAt ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  static List<String> _decodeUrls(String json) {
    try {
      final decoded = jsonDecode(json);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return const [];
  }
}
