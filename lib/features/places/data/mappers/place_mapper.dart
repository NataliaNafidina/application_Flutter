import '../../domain/entities/place.dart';
import '../catalog/places_catalog.dart';
import '../dto/place_dto.dart';

/// DTO → domain `Place`.
class PlaceMapper {
  const PlaceMapper();

  Place toEntity(PlaceDto dto) {
    final categoryId = PlacesCatalog.fromApiPlaceType(dto.placeType);
    final address =
        '${dto.lat.toStringAsFixed(5)}, ${dto.lon.toStringAsFixed(5)}';
    final description = dto.description.trim();
    final short = description.length > 120
        ? '${description.substring(0, 120)}…'
        : description;

    return Place(
      id: dto.id.toString(),
      name: dto.name,
      categoryId: categoryId,
      shortDescription: short,
      fullDescription: description,
      address: address,
      imageUrls: dto.images,
    );
  }

  List<Place> toEntities(List<PlaceDto> list) =>
      list.map(toEntity).toList(growable: false);
}
