import 'package:eidara/src/core/l10n/strings.g.dart';

/// Maps normalized Firebase / platform auth error codes to localized
/// user-safe copy (`PRD F1` — never leaks whether an email is registered on
/// sign-in or password reset).
abstract final class AuthErrorLocalizer {
  static String resolve(
    Translations t, {
    String? code,
    String? fallbackMessage,
  }) {
    final errors = t.auth.errors;
    switch (code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
      case 'invalid-login-credentials':
        return errors.invalidCredential;
      case 'email-already-in-use':
        return errors.emailAlreadyInUse;
      case 'weak-password':
        return errors.weakPassword;
      case 'invalid-email':
        return errors.invalidEmail;
      case 'network-request-failed':
        return errors.networkError;
      case 'too-many-requests':
        return errors.tooManyRequests;
      case 'user-disabled':
        return errors.userDisabled;
      case 'account-exists-with-different-credential':
        return errors.accountExistsWithDifferentCredential;
      case 'unsupported-platform':
        return errors.unsupportedPlatform;
      case 'clientConfigurationError':
      case 'providerConfigurationError':
      case 'missing-token':
        return errors.googleConfigError;
      case 'canceled':
      case 'interrupted':
        return errors.generic;
      default:
        final trimmed = fallbackMessage?.trim() ?? '';
        return trimmed.isNotEmpty ? trimmed : errors.generic;
    }
  }
}
