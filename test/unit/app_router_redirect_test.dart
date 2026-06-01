import 'package:flutter_test/flutter_test.dart';
import 'package:nafidina_navigator/core/router/app_redirect.dart';

void main() {
  group('appRedirect', () {
    test('redirects root to onboarding when not completed', () {
      expect(
        appRedirect(onboardingCompleted: false, matchedLocation: '/'),
        '/onboarding',
      );
    });

    test('redirects root to places when completed', () {
      expect(
        appRedirect(onboardingCompleted: true, matchedLocation: '/'),
        '/places',
      );
    });

    test('blocks places until onboarding completed', () {
      expect(
        appRedirect(onboardingCompleted: false, matchedLocation: '/places'),
        '/onboarding',
      );
    });

    test('allows onboarding route before completion', () {
      expect(
        appRedirect(
          onboardingCompleted: false,
          matchedLocation: '/onboarding',
        ),
        isNull,
      );
    });

    test('allows repeat onboarding after completion', () {
      expect(
        appRedirect(
          onboardingCompleted: true,
          matchedLocation: '/onboarding',
        ),
        isNull,
      );
    });
  });

  group('parsePlaceIdFromPath', () {
    test('parses place id from path', () {
      expect(parsePlaceIdFromPath('/places/42'), '42');
      expect(parsePlaceIdFromPath('/places/abc-123'), 'abc-123');
    });

    test('returns null for reserved segments', () {
      expect(parsePlaceIdFromPath('/places/search'), isNull);
      expect(parsePlaceIdFromPath('/places/categories'), isNull);
    });

    test('returns null for non-detail paths', () {
      expect(parsePlaceIdFromPath('/places'), isNull);
      expect(parsePlaceIdFromPath('/favorites'), isNull);
    });
  });
}
