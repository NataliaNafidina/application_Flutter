import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Флаг прохождения онбординга (in-memory до step-04).
final onboardingCompletedProvider = StateProvider<bool>((ref) => false);

void markOnboardingCompleted(WidgetRef ref) {
  ref.read(onboardingCompletedProvider.notifier).state = true;
}
