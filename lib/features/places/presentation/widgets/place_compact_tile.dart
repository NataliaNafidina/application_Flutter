import 'package:flutter/material.dart';

import '../../data/repositories/places_repository_mock.dart';
import '../../domain/entities/place.dart';
import 'place_image.dart';

class PlaceCompactTile extends StatelessWidget {
  const PlaceCompactTile({
    super.key,
    required this.place,
    required this.onTap,
  });

  final Place place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final category =
        PlacesRepositoryMock.categoryById(place.categoryId);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              height: 72,
              child: PlaceImage(
                imageUrl: place.imageUrl,
                height: 72,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category?.name ?? '',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Divider(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
