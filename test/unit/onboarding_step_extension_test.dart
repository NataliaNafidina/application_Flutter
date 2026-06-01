import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/features/onboarding/content/onboarding_slides.dart';
import 'package:nafidina_navigator/features/onboarding/content/onboarding_step_extension.dart';

void main() {
  group('OnboardingStepExtension', () {
    test('валидный индекс возвращает данные слайда', () {
      const step = 1;
      expect(step.isValidOnboardingStep, isTrue);
      expect(step.onboardingSlide, onboardingSlides[1]);
      expect(step.onboardingSlide.title, contains('категориям'));
    });

    test('последний шаг помечается isLastOnboardingStep', () {
      final lastIndex = onboardingSlides.length - 1;
      expect(lastIndex.isLastOnboardingStep, isTrue);
      expect((lastIndex - 1).isLastOnboardingStep, isFalse);
    });

    test('индекс вне диапазона невалиден', () {
      expect((-1).isValidOnboardingStep, isFalse);
      expect(onboardingSlides.length.isValidOnboardingStep, isFalse);
    });
  });
}
