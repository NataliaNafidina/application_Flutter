import 'package:json_annotation/json_annotation.dart';

part 'filter_places_request_dto.g.dart';

/// Тело `POST /filtered_places` (PlacesFilterRequestDto на бекенде).
@JsonSerializable(includeIfNull: false)
class FilterPlacesRequestDto {
  const FilterPlacesRequestDto({
    this.lat,
    this.lng,
    this.radius,
    this.typeFilter,
    this.nameFilter,
  });

  final double? lat;
  final double? lng;
  final double? radius;
  final List<String>? typeFilter;
  final String? nameFilter;

  Map<String, dynamic> toJson() => _$FilterPlacesRequestDtoToJson(this);
}
