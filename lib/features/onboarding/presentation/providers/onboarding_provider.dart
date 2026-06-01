import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../settings/presentation/providers/theme_mode_provider.dart';

final onboardingCompletedProvider =
    StateNotifierProvider<OnboardingNotifier, bool>(OnboardingNotifier.new);

class OnboardingNotifier extends StateNotifier<bool> {
  OnboardingNotifier(this._ref) : super(false) {
    _load();
  }

  final Ref _ref;

  Future<void> _load() async {
    final done =
        await _ref.read(settingsRepositoryProvider).isOnboardingCompleted();
    state = done;
  }

  Future<void> complete() async {
    await _ref.read(settingsRepositoryProvider).setOnboardingCompleted(true);
    state = true;
  }
}

void markOnboardingCompleted(WidgetRef ref) {
  ref.read(onboardingCompletedProvider.notifier).complete();
}
