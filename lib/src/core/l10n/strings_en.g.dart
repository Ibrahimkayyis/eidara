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
	@override String get subtitle => 'Gym training guide & progress tracker — Walking Skeleton';
}

// Path: common
class _Translations$common$en extends Translations$common$id {
	_Translations$common$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get loading => 'Loading...';
	@override String get retry => 'Retry';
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
	@override String get title => 'SIGN IN TO EIDARA';
	@override String get subtitle => 'Sign in to sync your training programs and workout history.';
	@override String get emailLabel => 'Email';
	@override String get emailHint => 'name@email.com';
	@override String get passwordLabel => 'Password';
	@override String get passwordHint => 'At least 6 characters';
	@override String get signIn => 'Sign In';
	@override String get register => 'Create Account';
	@override String get switchToRegister => 'Don\'t have an account? Register';
	@override String get switchToSignIn => 'Already have an account? Sign In';
	@override String get continueWithGoogle => 'Continue with Google';
	@override String get continueWithApple => 'Continue with Apple';
	@override String get invalidEmail => 'Please enter a valid email address.';
	@override String get invalidPassword => 'Password must be at least 6 characters.';
	@override String get authFailed => 'Authentication failed. Please check your connection or credentials.';
	@override String signedInAs({required Object email}) => 'Signed in as: ${email}';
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
			'app.subtitle' => 'Gym training guide & progress tracker — Walking Skeleton',
			'common.loading' => 'Loading...',
			'common.retry' => 'Retry',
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
			'auth.title' => 'SIGN IN TO EIDARA',
			'auth.subtitle' => 'Sign in to sync your training programs and workout history.',
			'auth.emailLabel' => 'Email',
			'auth.emailHint' => 'name@email.com',
			'auth.passwordLabel' => 'Password',
			'auth.passwordHint' => 'At least 6 characters',
			'auth.signIn' => 'Sign In',
			'auth.register' => 'Create Account',
			'auth.switchToRegister' => 'Don\'t have an account? Register',
			'auth.switchToSignIn' => 'Already have an account? Sign In',
			'auth.continueWithGoogle' => 'Continue with Google',
			'auth.continueWithApple' => 'Continue with Apple',
			'auth.invalidEmail' => 'Please enter a valid email address.',
			'auth.invalidPassword' => 'Password must be at least 6 characters.',
			'auth.authFailed' => 'Authentication failed. Please check your connection or credentials.',
			'auth.signedInAs' => ({required Object email}) => 'Signed in as: ${email}',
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
