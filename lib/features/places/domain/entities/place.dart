/// Место каталога — [.pldf/data-model.md](.pldf/data-model.md).
class Place {
  const Place({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.shortDescription,
    required this.fullDescription,
    required this.address,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String categoryId;
  final String shortDescription;
  final String fullDescription;
  final String address;
  final String? imageUrl;

  Place copyWith({
    String? id,
    String? name,
    String? categoryId,
    String? shortDescription,
    String? fullDescription,
    String? address,
    String? imageUrl,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      shortDescription: shortDescription ?? this.shortDescription,
      fullDescription: fullDescription ?? this.fullDescription,
      address: address ?? this.address,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
