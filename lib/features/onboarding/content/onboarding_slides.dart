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
    subtitle: 'Ищи новые локации и сохраняй самые любимые.',
    icon: Icons.signpost_outlined,
  ),
  OnboardingSlideData(
    title: 'Ищи и фильтруй по категориям',
    subtitle:
        'Музеи, парки, кафе и другие места — выбери то, что интересно именно тебе.',
    icon: Icons.search,
  ),
  OnboardingSlideData(
    title: 'Сохраняй в избранное',
    subtitle: 'Понравившиеся места всегда под рукой — без повторного поиска.',
    icon: Icons.favorite_border,
  ),
];
