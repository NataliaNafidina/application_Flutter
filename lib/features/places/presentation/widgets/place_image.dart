import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme_context.dart';

/// Заголовок для Wikimedia Commons (требование robot policy).
const _imageRequestHeaders = {
  'User-Agent': 'NafidinaNavigator/1.0 (Flutter; educational non-commercial app)',
};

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
        headers: imageUrl!.contains('wikimedia.org')
            ? _imageRequestHeaders
            : const {},
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            height: height,
            width: double.infinity,
            color: context.surfaceMuted,
            alignment: Alignment.center,
            child: CircularProgressIndicator(
              value: progress.expectedTotalBytes != null
                  ? progress.cumulativeBytesLoaded /
                      progress.expectedTotalBytes!
                  : null,
              color: context.primaryAction,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) =>
            _placeholder(context, height),
      );
    } else {
      child = _placeholder(context, height);
    }

    return ClipRRect(borderRadius: radius, child: child);
  }

  Widget _placeholder(BuildContext context, double height) {
    return Container(
      height: height,
      width: double.infinity,
      color: context.surfaceMuted,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_outlined,
        size: 48,
        color: context.accentIcon,
      ),
    );
  }
}
