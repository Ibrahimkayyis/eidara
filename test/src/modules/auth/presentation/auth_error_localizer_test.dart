import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/modules/auth/presentation/utils/auth_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthErrorLocalizer', () {
    test(
      'maps credential codes to identical safe non-leaking copy (ID & EN)',
      () {
        final id = AppLocale.id.buildSync();
        final en = AppLocale.en.buildSync();

        for (final code in [
          'invalid-credential',
          'wrong-password',
          'user-not-found',
          'invalid-login-credentials',
        ]) {
          expect(
            AuthErrorLocalizer.resolve(id, code: code),
            id.auth.errors.invalidCredential,
          );
          expect(
            AuthErrorLocalizer.resolve(en, code: code),
            en.auth.errors.invalidCredential,
          );
        }
      },
    );

    test(
      'maps registration, network, rate-limit, and platform codes (ID & EN)',
      () {
        final id = AppLocale.id.buildSync();
        final en = AppLocale.en.buildSync();

        expect(
          AuthErrorLocalizer.resolve(id, code: 'email-already-in-use'),
          id.auth.errors.emailAlreadyInUse,
        );
        expect(
          AuthErrorLocalizer.resolve(en, code: 'weak-password'),
          en.auth.errors.weakPassword,
        );
        expect(
          AuthErrorLocalizer.resolve(id, code: 'network-request-failed'),
          id.auth.errors.networkError,
        );
        expect(
          AuthErrorLocalizer.resolve(en, code: 'too-many-requests'),
          en.auth.errors.tooManyRequests,
        );
        expect(
          AuthErrorLocalizer.resolve(id, code: 'unsupported-platform'),
          id.auth.errors.unsupportedPlatform,
        );
        expect(
          AuthErrorLocalizer.resolve(en, code: 'clientConfigurationError'),
          en.auth.errors.googleConfigError,
        );
        expect(
          AuthErrorLocalizer.resolve(
            en,
            code: 'account-exists-with-different-credential',
          ),
          en.auth.errors.accountExistsWithDifferentCredential,
        );
      },
    );

    test(
      'falls back to fallbackMessage or generic copy when code is unknown',
      () {
        final en = AppLocale.en.buildSync();

        expect(
          AuthErrorLocalizer.resolve(
            en,
            fallbackMessage: 'Custom server message',
          ),
          'Custom server message',
        );
        expect(
          AuthErrorLocalizer.resolve(en, code: 'unmapped-code'),
          en.auth.errors.generic,
        );
      },
    );
  });

  group('FlavorConfig Google OAuth serverClientId mapping', () {
    test('resolves matching Web OAuth client ID for dev and prod projects', () {
      expect(
        FlavorConfig.googleServerClientIdForProject('eidara-app-dev'),
        FlavorConfig.dev.googleServerClientId,
      );
      expect(
        FlavorConfig.googleServerClientIdForProject('eidara-app-prod'),
        FlavorConfig.prod.googleServerClientId,
      );
      expect(
        FlavorConfig.googleServerClientIdForProject('unknown-project'),
        isNull,
      );
    });
  });
}
