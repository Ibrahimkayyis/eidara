///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEn _root = this; // ignore: unused_field

	@override 
	TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$app$en app = _Translations$app$en._(_root);
	@override late final _Translations$splash$en splash = _Translations$splash$en._(_root);
	@override late final _Translations$common$en common = _Translations$common$en._(_root);
	@override late final _Translations$settings$en settings = _Translations$settings$en._(_root);
	@override late final _Translations$auth$en auth = _Translations$auth$en._(_root);
	@override late final _Translations$diagnostics$en diagnostics = _Translations$diagnostics$en._(_root);
}

// Path: app
class _Translations$app$en extends Translations$app$id {
	_Translations$app$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get name => 'Eidara';
	@override String get tagline => 'BECOME WHO\nYOU CHOOSE\nTO BE.';
	@override String get taglineInline => 'BECOME WHO YOU CHOOSE TO BE.';
	@override String get subtitle => 'Gym training guide & progress tracker — Walking Skeleton';
}

// Path: splash
class _Translations$splash$en extends Translations$splash$id {
	_Translations$splash$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get logoSemantics => 'Eidara Logo';
	@override String get errorTitle => 'Unable to start app';
	@override String get errorSubtitle => 'We encountered an issue checking your session. Please try again.';
}

// Path: common
class _Translations$common$en extends Translations$common$id {
	_Translations$common$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get loading => 'Loading...';
	@override String get retry => 'Retry';
	@override String get back => 'Back';
	@override String get logout => 'Sign Out';
	@override String get devBadge => 'DEV';
	@override String get prodBadge => 'PROD';
}

// Path: settings
class _Translations$settings$en extends Translations$settings$id {
	_Translations$settings$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Theme & Language';
	@override String get themeLabel => 'Theme';
	@override String get themeSystem => 'System';
	@override String get themeLight => 'Light';
	@override String get themeDark => 'Dark';
	@override String get languageLabel => 'Language';
	@override String get langId => 'Indonesia';
	@override String get langEn => 'English';
}

// Path: auth
class _Translations$auth$en extends Translations$auth$id {
	_Translations$auth$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'SIGN IN.';
	@override String get subtitle => 'Pick up where your training left off.';
	@override String get registerTitle => 'CREATE ACCOUNT.';
	@override String get registerSubtitle => 'Become who you choose to be.';
	@override String get resetPasswordTitle => 'RESET PASSWORD.';
	@override String get resetPasswordSubtitle => 'Enter your account email and we\'ll send a link to reset your password.';
	@override String get sendResetLink => 'Send Reset Link';
	@override String get resetLinkSent => 'Reset link sent';
	@override String get resetLinkSentDescription => 'If an account matches this email, check your inbox for reset instructions.';
	@override String get didntGetIt => 'Didn\'t get it?';
	@override String resendIn({required Object seconds}) => 'Resend in ${seconds}s';
	@override String get resendLink => 'Resend link';
	@override String get backToSignIn => 'Back to Sign In';
	@override String get fullNameLabel => 'Full Name';
	@override String get fullNameHint => 'Alex Morgan';
	@override String get emailLabel => 'Email';
	@override String get emailHint => 'you@example.com';
	@override String get passwordLabel => 'Password';
	@override String get passwordHint => 'Enter your password';
	@override String get registerPasswordHint => 'Min. 8 characters';
	@override String get confirmPasswordLabel => 'Confirm Password';
	@override String get confirmPasswordHint => 'Re-enter password';
	@override String get showPassword => 'Show';
	@override String get hidePassword => 'Hide';
	@override String get forgotPassword => 'Forgot password?';
	@override String get signIn => 'Sign In';
	@override String get register => 'Create Account';
	@override String get orContinueWith => 'or continue with';
	@override String get newToEidara => 'New to Eidara?';
	@override String get createAccount => 'Create Account';
	@override String get alreadyHaveAccount => 'Already have an account?';
	@override String get googleShort => 'Google';
	@override String get appleShort => 'Apple';
	@override String get switchToRegister => 'Don\'t have an account? Register';
	@override String get switchToSignIn => 'Already have an account? Sign In';
	@override String get continueWithGoogle => 'Continue with Google';
	@override String get continueWithApple => 'Continue with Apple';
	@override String get invalidFullName => 'Full name must be at least 2 characters.';
	@override String get invalidEmail => 'Please enter a valid email address.';
	@override String get emptyPassword => 'Please enter your password.';
	@override String get invalidPassword => 'Password must be at least 8 characters.';
	@override String get passwordMismatch => 'Passwords do not match.';
	@override String get authFailed => 'Email or password is incorrect. Please try again.';
	@override String get forgotPasswordComingSoon => 'Password reset screen is coming soon.';
	@override String get createAccountComingSoon => 'Registration screen is coming soon.';
	@override String signedInAs({required Object email}) => 'Signed in as: ${email}';
	@override late final _Translations$auth$errors$en errors = _Translations$auth$errors$en._(_root);
}

// Path: diagnostics
class _Translations$diagnostics$en extends Translations$diagnostics$id {
	_Translations$diagnostics$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'STACK VALIDATION';
	@override String get subtitle => 'End-to-end Walking Skeleton verification before building P0 features.';
	@override String get shimmerTitle => 'UI, ScreenUtil & Shimmer';
	@override String get shimmerToggle => 'Toggle Shimmer Skeleton';
	@override String get hiveTitle => 'Hive CE Local-First';
	@override String get hiveDescription => 'Save session aggregate + sets with stable ID, awaited write, and flush().';
	@override String get hiveSave => 'Save & Flush Test Session';
	@override String get hiveReload => 'Reload from Hive';
	@override String get hiveEmpty => 'No local test records in Hive CE for this account yet.';
	@override String hiveSaved({required Object count, required Object id}) => 'Saved locally: ${count} records (latest: ${id})';
	@override String get firestoreTitle => 'Firestore Offline Sync';
	@override String get firestoreDescription => 'Write a doc to users/{uid}/diagnostics/{id}. Test in airplane mode then reconnect.';
	@override String get firestoreWrite => 'Write Test Document';
	@override String firestoreStatus({required Object status}) => 'Last status: ${status}';
	@override String get timerTitle => 'Rest Timer & Local Notifications';
	@override String get timerDescription => 'Timestamp-based timer (restEndsAtUtc) + 15-second local notification.';
	@override String get timerStart => 'Start 15s Timer';
	@override String get timerCancel => 'Cancel Timer';
	@override String timerRemaining({required Object seconds}) => 'Remaining: ${seconds} s';
	@override String get timerIdle => 'Timer idle';
	@override String get timerDone => 'Rest time complete!';
	@override String get timerPermissionDenied => 'Notification permission denied; in-app countdown remains active.';
	@override String get crashlyticsTitle => 'Firebase Crashlytics';
	@override String get crashlyticsDescription => 'Send a non-fatal error or test crash to Firebase console (DEV only).';
	@override String get crashlyticsNonFatal => 'Send Non-Fatal Error';
	@override String get crashlyticsTestCrash => 'Trigger Test Crash';
	@override String get crashlyticsSent => 'Non-fatal error sent to Crashlytics.';
}

// Path: auth.errors
class _Translations$auth$errors$en extends Translations$auth$errors$id {
	_Translations$auth$errors$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get invalidCredential => 'Email or password is incorrect. Please try again.';
	@override String get emailAlreadyInUse => 'This email is already registered. Please sign in or reset your password.';
	@override String get weakPassword => 'Password is too weak. Use at least 8 characters with a stronger mix.';
	@override String get invalidEmail => 'Please enter a valid email address.';
	@override String get networkError => 'No internet connection. First-time sign-in and password reset require internet.';
	@override String get tooManyRequests => 'Too many attempts. Please wait a few minutes and try again.';
	@override String get userDisabled => 'This account has been disabled. Contact support for assistance.';
	@override String get accountExistsWithDifferentCredential => 'This email is already linked to another sign-in method. Use your previous method.';
	@override String get unsupportedPlatform => 'Sign in with Apple is only available on Apple (iOS) devices.';
	@override String get googleConfigError => 'Google Sign-In configuration is incomplete. Please try again later.';
	@override String get generic => 'Authentication failed. Please try again.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'Eidara',
			'app.tagline' => 'BECOME WHO\nYOU CHOOSE\nTO BE.',
			'app.taglineInline' => 'BECOME WHO YOU CHOOSE TO BE.',
			'app.subtitle' => 'Gym training guide & progress tracker — Walking Skeleton',
			'splash.logoSemantics' => 'Eidara Logo',
			'splash.errorTitle' => 'Unable to start app',
			'splash.errorSubtitle' => 'We encountered an issue checking your session. Please try again.',
			'common.loading' => 'Loading...',
			'common.retry' => 'Retry',
			'common.back' => 'Back',
			'common.logout' => 'Sign Out',
			'common.devBadge' => 'DEV',
			'common.prodBadge' => 'PROD',
			'settings.title' => 'Theme & Language',
			'settings.themeLabel' => 'Theme',
			'settings.themeSystem' => 'System',
			'settings.themeLight' => 'Light',
			'settings.themeDark' => 'Dark',
			'settings.languageLabel' => 'Language',
			'settings.langId' => 'Indonesia',
			'settings.langEn' => 'English',
			'auth.title' => 'SIGN IN.',
			'auth.subtitle' => 'Pick up where your training left off.',
			'auth.registerTitle' => 'CREATE ACCOUNT.',
			'auth.registerSubtitle' => 'Become who you choose to be.',
			'auth.resetPasswordTitle' => 'RESET PASSWORD.',
			'auth.resetPasswordSubtitle' => 'Enter your account email and we\'ll send a link to reset your password.',
			'auth.sendResetLink' => 'Send Reset Link',
			'auth.resetLinkSent' => 'Reset link sent',
			'auth.resetLinkSentDescription' => 'If an account matches this email, check your inbox for reset instructions.',
			'auth.didntGetIt' => 'Didn\'t get it?',
			'auth.resendIn' => ({required Object seconds}) => 'Resend in ${seconds}s',
			'auth.resendLink' => 'Resend link',
			'auth.backToSignIn' => 'Back to Sign In',
			'auth.fullNameLabel' => 'Full Name',
			'auth.fullNameHint' => 'Alex Morgan',
			'auth.emailLabel' => 'Email',
			'auth.emailHint' => 'you@example.com',
			'auth.passwordLabel' => 'Password',
			'auth.passwordHint' => 'Enter your password',
			'auth.registerPasswordHint' => 'Min. 8 characters',
			'auth.confirmPasswordLabel' => 'Confirm Password',
			'auth.confirmPasswordHint' => 'Re-enter password',
			'auth.showPassword' => 'Show',
			'auth.hidePassword' => 'Hide',
			'auth.forgotPassword' => 'Forgot password?',
			'auth.signIn' => 'Sign In',
			'auth.register' => 'Create Account',
			'auth.orContinueWith' => 'or continue with',
			'auth.newToEidara' => 'New to Eidara?',
			'auth.createAccount' => 'Create Account',
			'auth.alreadyHaveAccount' => 'Already have an account?',
			'auth.googleShort' => 'Google',
			'auth.appleShort' => 'Apple',
			'auth.switchToRegister' => 'Don\'t have an account? Register',
			'auth.switchToSignIn' => 'Already have an account? Sign In',
			'auth.continueWithGoogle' => 'Continue with Google',
			'auth.continueWithApple' => 'Continue with Apple',
			'auth.invalidFullName' => 'Full name must be at least 2 characters.',
			'auth.invalidEmail' => 'Please enter a valid email address.',
			'auth.emptyPassword' => 'Please enter your password.',
			'auth.invalidPassword' => 'Password must be at least 8 characters.',
			'auth.passwordMismatch' => 'Passwords do not match.',
			'auth.authFailed' => 'Email or password is incorrect. Please try again.',
			'auth.forgotPasswordComingSoon' => 'Password reset screen is coming soon.',
			'auth.createAccountComingSoon' => 'Registration screen is coming soon.',
			'auth.signedInAs' => ({required Object email}) => 'Signed in as: ${email}',
			'auth.errors.invalidCredential' => 'Email or password is incorrect. Please try again.',
			'auth.errors.emailAlreadyInUse' => 'This email is already registered. Please sign in or reset your password.',
			'auth.errors.weakPassword' => 'Password is too weak. Use at least 8 characters with a stronger mix.',
			'auth.errors.invalidEmail' => 'Please enter a valid email address.',
			'auth.errors.networkError' => 'No internet connection. First-time sign-in and password reset require internet.',
			'auth.errors.tooManyRequests' => 'Too many attempts. Please wait a few minutes and try again.',
			'auth.errors.userDisabled' => 'This account has been disabled. Contact support for assistance.',
			'auth.errors.accountExistsWithDifferentCredential' => 'This email is already linked to another sign-in method. Use your previous method.',
			'auth.errors.unsupportedPlatform' => 'Sign in with Apple is only available on Apple (iOS) devices.',
			'auth.errors.googleConfigError' => 'Google Sign-In configuration is incomplete. Please try again later.',
			'auth.errors.generic' => 'Authentication failed. Please try again.',
			'diagnostics.title' => 'STACK VALIDATION',
			'diagnostics.subtitle' => 'End-to-end Walking Skeleton verification before building P0 features.',
			'diagnostics.shimmerTitle' => 'UI, ScreenUtil & Shimmer',
			'diagnostics.shimmerToggle' => 'Toggle Shimmer Skeleton',
			'diagnostics.hiveTitle' => 'Hive CE Local-First',
			'diagnostics.hiveDescription' => 'Save session aggregate + sets with stable ID, awaited write, and flush().',
			'diagnostics.hiveSave' => 'Save & Flush Test Session',
			'diagnostics.hiveReload' => 'Reload from Hive',
			'diagnostics.hiveEmpty' => 'No local test records in Hive CE for this account yet.',
			'diagnostics.hiveSaved' => ({required Object count, required Object id}) => 'Saved locally: ${count} records (latest: ${id})',
			'diagnostics.firestoreTitle' => 'Firestore Offline Sync',
			'diagnostics.firestoreDescription' => 'Write a doc to users/{uid}/diagnostics/{id}. Test in airplane mode then reconnect.',
			'diagnostics.firestoreWrite' => 'Write Test Document',
			'diagnostics.firestoreStatus' => ({required Object status}) => 'Last status: ${status}',
			'diagnostics.timerTitle' => 'Rest Timer & Local Notifications',
			'diagnostics.timerDescription' => 'Timestamp-based timer (restEndsAtUtc) + 15-second local notification.',
			'diagnostics.timerStart' => 'Start 15s Timer',
			'diagnostics.timerCancel' => 'Cancel Timer',
			'diagnostics.timerRemaining' => ({required Object seconds}) => 'Remaining: ${seconds} s',
			'diagnostics.timerIdle' => 'Timer idle',
			'diagnostics.timerDone' => 'Rest time complete!',
			'diagnostics.timerPermissionDenied' => 'Notification permission denied; in-app countdown remains active.',
			'diagnostics.crashlyticsTitle' => 'Firebase Crashlytics',
			'diagnostics.crashlyticsDescription' => 'Send a non-fatal error or test crash to Firebase console (DEV only).',
			'diagnostics.crashlyticsNonFatal' => 'Send Non-Fatal Error',
			'diagnostics.crashlyticsTestCrash' => 'Trigger Test Crash',
			'diagnostics.crashlyticsSent' => 'Non-fatal error sent to Crashlytics.',
			_ => null,
		};
	}
}
