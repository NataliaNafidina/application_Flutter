import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class PlaceImage extends StatelessWidget {
  const PlaceImage({
    super.key,
    this.imageUrl,
    this.height = 200,
    this.borderRadius,
  });

  final String? imageUrl;
  final double height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.zero;

    Widget child;
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      child = Image.network(
        imageUrl!,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _placeholder(height),
      );
    } else {
      child = _placeholder(height);
    }

    return ClipRRect(borderRadius: radius, child: child);
  }

  Widget _placeholder(double height) {
    return Container(
      height: height,
      width: double.infinity,
      color: AppColors.accentBg,
      alignment: Alignment.center,
      child: const Icon(Icons.image_outlined, size: 48, color: AppColors.accentDark),
    );
  }
}
