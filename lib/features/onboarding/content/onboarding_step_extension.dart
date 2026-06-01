import 'onboarding_slides.dart';

/// Расширение для работы с индексом шага онбординга (ЛР5).
extension OnboardingStepExtension on int {
  bool get isValidOnboardingStep =>
      this >= 0 && this < onboardingSlides.length;

  bool get isLastOnboardingStep => this == onboardingSlides.length - 1;

  OnboardingSlideData get onboardingSlide => onboardingSlides[this];
}
