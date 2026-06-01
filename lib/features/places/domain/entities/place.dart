/// Место каталога — [.pldf/data-model.md](.pldf/data-model.md).
class Place {
  const Place({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.shortDescription,
    required this.fullDescription,
    required this.address,
    this.imageUrls = const [],
  });

  final String id;
  final String name;
  final String categoryId;
  final String shortDescription;
  final String fullDescription;
  final String address;
  final List<String> imageUrls;

  /// Первое фото — обложка в списке и поиске.
  String? get coverImageUrl =>
      imageUrls.isNotEmpty ? imageUrls.first : null;

  Place copyWith({
    String? id,
    String? name,
    String? categoryId,
    String? shortDescription,
    String? fullDescription,
    String? address,
    List<String>? imageUrls,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      shortDescription: shortDescription ?? this.shortDescription,
      fullDescription: fullDescription ?? this.fullDescription,
      address: address ?? this.address,
      imageUrls: imageUrls ?? this.imageUrls,
    );
  }
}
