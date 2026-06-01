import 'package:flutter/material.dart';

class OnboardingSlideData {
  const OnboardingSlideData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

const onboardingSlides = [
  OnboardingSlideData(
    title: 'Добро пожаловать в Путеводитель',
    subtitle: '',
    icon: Icons.signpost_outlined,
  ),
  OnboardingSlideData(
    title: 'Ищи и фильтруй по категориям',
    subtitle:
        'Музеи, храмы, театры и памятники — выбери то, что хочется увидеть сегодня.',
    icon: Icons.search,
  ),
  OnboardingSlideData(
    title: 'Сохраняй в избранное',
    subtitle: 'Эрмитаж, Невский, Спас на Крови — любимые места всегда под рукой.',
    icon: Icons.favorite_border,
  ),
];
