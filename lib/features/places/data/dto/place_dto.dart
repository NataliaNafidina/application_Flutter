import 'package:json_annotation/json_annotation.dart';

part 'place_dto.g.dart';

/// DTO места с учебного API (surfstudio/flutter-course-backend).
@JsonSerializable(createToJson: false)
class PlaceDto {
  const PlaceDto({
    required this.id,
    required this.name,
    required this.description,
    required this.placeType,
    required this.images,
    required this.lat,
    required this.lon,
    this.distance,
  });

  final int id;
  final String description;
  final double? distance;
  @JsonKey(name: 'urls', defaultValue: <String>[])
  final List<String> images;
  final double lat;
  @JsonKey(name: 'lng')
  final double lon;
  final String name;
  final String placeType;

  factory PlaceDto.fromJson(Map<String, dynamic> json) =>
      _$PlaceDtoFromJson(json);
}
