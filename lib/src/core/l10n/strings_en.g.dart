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
	@override late final _Translations$onboarding$en onboarding = _Translations$onboarding$en._(_root);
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

// Path: onboarding
class _Translations$onboarding$en extends Translations$onboarding$id {
	_Translations$onboarding$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Skip';
	@override String get continueAction => 'Continue';
	@override String stepOptional({required Object current, required Object total}) => 'STEP ${current} OF ${total} · OPTIONAL';
	@override String stepTrainingDirection({required Object current, required Object total}) => 'STEP ${current} OF ${total} · TRAINING DIRECTION';
	@override String stepExperienceLevel({required Object current, required Object total}) => 'STEP ${current} OF ${total} · EXPERIENCE LEVEL';
	@override String stepWeeklySchedule({required Object current, required Object total}) => 'STEP ${current} OF ${total} · WEEKLY TARGET & DAYS';
	@override String stepRecommendedProgram({required Object current, required Object total}) => 'STEP ${current} OF ${total} · RECOMMENDED PROGRAM';
	@override late final _Translations$onboarding$preview$en preview = _Translations$onboarding$preview$en._(_root);
	@override late final _Translations$onboarding$welcome$en welcome = _Translations$onboarding$welcome$en._(_root);
	@override late final _Translations$onboarding$builder$en builder = _Translations$onboarding$builder$en._(_root);
	@override late final _Translations$onboarding$catalogPicker$en catalogPicker = _Translations$onboarding$catalogPicker$en._(_root);
	@override late final _Translations$onboarding$schedule$en schedule = _Translations$onboarding$schedule$en._(_root);
	@override late final _Translations$onboarding$level$en level = _Translations$onboarding$level$en._(_root);
	@override late final _Translations$onboarding$goal$en goal = _Translations$onboarding$goal$en._(_root);
	@override late final _Translations$onboarding$profile$en profile = _Translations$onboarding$profile$en._(_root);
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

// Path: onboarding.preview
class _Translations$onboarding$preview$en extends Translations$onboarding$preview$id {
	_Translations$onboarding$preview$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String daysPerWeekChip({required Object days}) => '${days} Days / Wk';
	@override String sessionLabel({required Object day, required Object letter}) => '${day} · SESSION ${letter}';
	@override String sessionMeta({required Object count, required Object restSeconds}) => '${count} exercises · ${restSeconds}s rest';
	@override String moreExercises({required Object count}) => '+ ${count} more';
	@override String restDurationShort({required Object restSeconds}) => '${restSeconds}s rest';
	@override String get disclaimer => 'General training guide only — not medical advice. Start light and prioritize proper technique.';
	@override String get startProgram => 'Start This Program';
	@override String get customizePlan => 'Customize This Plan';
	@override String exercisesCountPill({required Object count}) => '${count} Exercises';
	@override String totalSetsPill({required Object sets}) => '${sets} Total Sets';
	@override String estimatedMinutesPill({required Object minutes}) => '~${minutes} min';
	@override String get guideButton => 'Guide';
	@override String guideComingSoon({required Object name}) => 'Exercise guide for ${name} will be available in the full catalog.';
	@override String get customizeSession => 'Customize This Session';
	@override String get closeSheetSemantics => 'Close session details';
	@override late final _Translations$onboarding$preview$muscles$en muscles = _Translations$onboarding$preview$muscles$en._(_root);
	@override late final _Translations$onboarding$preview$equipment$en equipment = _Translations$onboarding$preview$equipment$en._(_root);
	@override late final _Translations$onboarding$preview$equipmentDetail$en equipmentDetail = _Translations$onboarding$preview$equipmentDetail$en._(_root);
	@override late final _Translations$onboarding$preview$dayAbbrev$en dayAbbrev = _Translations$onboarding$preview$dayAbbrev$en._(_root);
	@override late final _Translations$onboarding$preview$goalChip$en goalChip = _Translations$onboarding$preview$goalChip$en._(_root);
	@override late final _Translations$onboarding$preview$levelChip$en levelChip = _Translations$onboarding$preview$levelChip$en._(_root);
	@override late final _Translations$onboarding$preview$titles$en titles = _Translations$onboarding$preview$titles$en._(_root);
	@override late final _Translations$onboarding$preview$sessionFocus$en sessionFocus = _Translations$onboarding$preview$sessionFocus$en._(_root);
}

// Path: onboarding.welcome
class _Translations$onboarding$welcome$en extends Translations$onboarding$welcome$id {
	_Translations$onboarding$welcome$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'WELCOME\nTO EIDARA.';
	@override String get subtitle => 'Become who you choose to be. Your training plan, offline logging, and weekly streak are ready.';
	@override String get goalLabel => 'GOAL';
	@override String get targetLabel => 'TARGET';
	@override String get goalFlexible => 'Flexible';
	@override String targetPerWeek({required Object days}) => '${days}× / week';
	@override String get footerNote => 'You can change your goal, schedule, or units anytime.';
	@override String get goToDashboard => 'Go to Dashboard';
}

// Path: onboarding.builder
class _Translations$onboarding$builder$en extends Translations$onboarding$builder$id {
	_Translations$onboarding$builder$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get screenTitle => 'PROGRAM BUILDER';
	@override String get programNameLabel => 'PROGRAM NAME';
	@override String customCopyMeta({required Object count}) => '${count}× / wk · Custom Copy';
	@override String copyNameTemplate({required Object title}) => '${title} (Copy)';
	@override String get editAction => 'Edit';
	@override String get doneAction => 'Done';
	@override String dayTabLabel({required Object day, required Object letter}) => '${day} · ${letter}';
	@override String get addDay => '+ Day';
	@override String exercisesCount({required Object count}) => '${count} exercises';
	@override String get setsLabel => 'SETS';
	@override String get repsLabel => 'REPS';
	@override String get loadLabel => 'LOAD';
	@override String get estBadge => 'EST.';
	@override String get restLabel => 'REST';
	@override String get bodyweightShort => 'BW';
	@override String reorderHint({required Object count}) => '${count} exercises · Drag ⋮⋮ to reorder or tap a cell to edit';
	@override String get addExerciseFromCatalog => '+ Add Exercise from Catalog';
	@override String get saveAndActivate => 'Save & Activate Program';
	@override String get footerNote => 'Est. loads are calibrated from your profile · Editable anytime';
	@override String get moreOptionsSemantics => 'More program options';
	@override String removeExerciseSemantics({required Object name}) => 'Remove ${name}';
	@override String get resetToRecommended => 'Reset to Recommended';
	@override String get deleteSession => 'Remove Current Day';
	@override String get optionsEyebrow => 'SESSION & PROGRAM OPTIONS';
	@override String optionsSessionHeader({required Object dayTab, required Object title}) => '${dayTab} — ${title}';
	@override String get renameSessionTitle => 'Rename Session';
	@override String get renameSessionSubtitle => 'Change title or assigned training day';
	@override String get duplicateSessionTitle => 'Duplicate Session';
	@override String get duplicateSessionSubtitle => 'Copy exercises, sets, and rest timers';
	@override String get recalculateLoadsTitle => 'Recalculate Est. Loads';
	@override String get recalculateLoadsSubtitle => 'Refresh starting weights from profile';
	@override String get recalculateLoadsDone => 'Estimated starting loads refreshed.';
	@override String get resetDefaultsTitle => 'Reset to Template Defaults';
	@override String get resetDefaultsSubtitle => 'Restore original exercises & targets';
	@override String deleteSessionTitle({required Object dayTab}) => 'Delete Session (${dayTab})';
	@override String get deleteSessionSubtitle => 'Requires at least 1 session in program';
	@override String get discardChangesTitle => 'Discard Changes';
	@override String get discardChangesSubtitle => 'Exit builder without saving draft';
	@override String get sessionTitleLabel => 'Session Title';
	@override String get assignedDayLabel => 'Assigned Training Day';
	@override String get closeOptionsSemantics => 'Close options';
	@override String get editExerciseTitle => 'EDIT EXERCISE';
	@override String get loadKgLabel => 'Starting Load (kg)';
	@override String get loadOptionalHint => 'Leave empty for bodyweight';
	@override String get applyChanges => 'Apply Changes';
	@override String get cancelAction => 'Cancel';
	@override String get catalogTitle => 'EXERCISE CATALOG';
	@override String get catalogSearchHint => 'Search exercises...';
	@override String get catalogEmpty => 'No exercises match your search.';
	@override String get emptySessionHint => 'No exercises in this session yet. Add at least one exercise to save.';
	@override String get validationNameEmpty => 'Please enter a program name.';
	@override String get validationEmptySession => 'Every session must have at least one exercise.';
	@override late final _Translations$onboarding$builder$dayShortTitle$en dayShortTitle = _Translations$onboarding$builder$dayShortTitle$en._(_root);
	@override late final _Translations$onboarding$builder$titlesInline$en titlesInline = _Translations$onboarding$builder$titlesInline$en._(_root);
}

// Path: onboarding.catalogPicker
class _Translations$onboarding$catalogPicker$en extends Translations$onboarding$catalogPicker$id {
	_Translations$onboarding$catalogPicker$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get screenTitle => 'ADD EXERCISE';
	@override String get resetAction => 'Reset';
	@override String get closeSemantics => 'Close exercise catalog';
	@override String get searchHint => 'Search name or synonym (e.g. RDL, chest)...';
	@override late final _Translations$onboarding$catalogPicker$categories$en categories = _Translations$onboarding$catalogPicker$categories$en._(_root);
	@override String get filterAll => 'All';
	@override String equipmentFilter({required Object value}) => 'Equipment: ${value}';
	@override String levelFilter({required Object value}) => 'Level: ${value}';
	@override String typeFilter({required Object value}) => 'Type: ${value}';
	@override String get typeCompound => 'Compound';
	@override String get typeIsolation => 'Isolation';
	@override String get trackingLoad => 'Load';
	@override String get trackingBw => 'BW';
	@override String resultsSummary({required Object category, required Object count}) => '${category} · ${count} EXERCISES · OFFLINE';
	@override String selectedCount({required Object count}) => '${count} selected';
	@override String get inSessionBadge => 'In Session';
	@override String selectExerciseSemantics({required Object name}) => 'Select ${name}';
	@override String deselectExerciseSemantics({required Object name}) => 'Deselect ${name}';
	@override String addSingleCta({required Object session}) => 'Add 1 Exercise to ${session}';
	@override String addMultipleCta({required Object count, required Object session}) => 'Add ${count} Exercises to ${session}';
	@override String get selectToAddCta => 'Select Exercises to Add';
	@override String get footerNote => 'Offline catalog · Tap Guide ↗ for MuscleWiki form demo';
	@override String get emptyState => 'No exercises match your filters.';
}

// Path: onboarding.schedule
class _Translations$onboarding$schedule$en extends Translations$onboarding$schedule$id {
	_Translations$onboarding$schedule$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'WEEKLY SCHEDULE.';
	@override String get subtitle => 'Sets your weekly streak goal (Mon–Sun) and training reminders.';
	@override String get quickPresetsLabel => 'Quick Presets';
	@override String presetDays({required Object days}) => '${days} Days';
	@override String get customLabel => 'Custom (1–7 days)';
	@override String perWeekValue({required Object days}) => '${days} / wk';
	@override String get decreaseDaysSemantics => 'Decrease weekly training days';
	@override String get increaseDaysSemantics => 'Increase weekly training days';
	@override String trainingDaysLabel({required Object count}) => 'Training Days (${count} selected)';
	@override late final _Translations$onboarding$schedule$dayShort$en dayShort = _Translations$onboarding$schedule$dayShort$en._(_root);
	@override late final _Translations$onboarding$schedule$dayFull$en dayFull = _Translations$onboarding$schedule$dayFull$en._(_root);
	@override String recommendedSplitPrefix({required Object split}) => 'RECOMMENDED SPLIT · ${split}';
	@override late final _Translations$onboarding$schedule$splits$en splits = _Translations$onboarding$schedule$splits$en._(_root);
	@override String splitDescriptionWithContext({required Object level, required Object goal}) => 'Optimal recovery spacing for ${level} ${goal}. Training on another day still counts toward your weekly target.';
	@override String get splitDescriptionCustom => 'Custom weekly training target. Training on another day still counts toward your weekly target.';
	@override String get splitDescriptionFallback => 'Optimal recovery spacing for your weekly routine. Training on another day still counts toward your weekly target.';
	@override late final _Translations$onboarding$schedule$goalLower$en goalLower = _Translations$onboarding$schedule$goalLower$en._(_root);
	@override late final _Translations$onboarding$schedule$levelLower$en levelLower = _Translations$onboarding$schedule$levelLower$en._(_root);
	@override String get generatePlan => 'Generate My Plan';
}

// Path: onboarding.level
class _Translations$onboarding$level$en extends Translations$onboarding$level$id {
	_Translations$onboarding$level$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'YOUR EXPERIENCE.';
	@override String get subtitle => 'Used to calibrate weekly volume, recovery, and exercise complexity.';
	@override String get beginnerTitle => 'Beginner';
	@override String get beginnerDuration => 'New or under 6 months';
	@override String get beginnerDescription => 'Guided fundamental movements, clear rest timers, and steady progression.';
	@override String get intermediateTitle => 'Intermediate';
	@override String get intermediateDuration => '6 to 24 months consistent lifting';
	@override String get intermediateDescription => 'Balanced compound & isolation volume across multi-day splits.';
	@override String get advancedTitle => 'Advanced';
	@override String get advancedDuration => '2+ years structured training';
	@override String get advancedDescription => 'Higher weekly set volume and targeted muscle-group specialization.';
}

// Path: onboarding.goal
class _Translations$onboarding$goal$en extends Translations$onboarding$goal$id {
	_Translations$onboarding$goal$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'CHOOSE YOUR GOAL.';
	@override String get subtitle => 'Pick a guided program template, or build your own split from scratch.';
	@override String get bulkingTitle => 'Bulking';
	@override String get bulkingDescription => 'Build muscle mass & strength with progressive overload splits.';
	@override String get bulkingTag => 'Hypertrophy · Progressive Overload';
	@override String get cuttingTitle => 'Cutting';
	@override String get cuttingDescription => 'Preserve lean strength while training at sustainable volume.';
	@override String get cuttingTag => 'Strength Retention · High Output';
	@override String get customTitle => 'Build My Own';
	@override String get customDescription => 'Create custom sessions, exercises, sets, reps, and rest timers.';
	@override String get customTag => 'Custom Program Builder';
}

// Path: onboarding.profile
class _Translations$onboarding$profile$en extends Translations$onboarding$profile$id {
	_Translations$onboarding$profile$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'YOUR PROFILE.';
	@override String get subtitle => 'Optional — helps estimate conservative starting weights. Edit or clear anytime.';
	@override String get unitsLabel => 'Units';
	@override String get metricOption => 'Metric (cm / kg)';
	@override String get imperialOption => 'Imperial (ft / lbs)';
	@override String get genderLabel => 'Gender (Optional)';
	@override String get genderMale => 'Male';
	@override String get genderFemale => 'Female';
	@override String get genderSkip => 'Skip';
	@override String get heightLabel => 'Height (Optional)';
	@override String get weightLabel => 'Weight (Optional)';
	@override String get unitCm => 'cm';
	@override String get unitFt => 'ft';
	@override String get unitKg => 'kg';
	@override String get unitLbs => 'lbs';
	@override String get privacyNote => 'Stored privately on your device. Used only for weight estimates.';
	@override String get invalidNumber => 'Please enter a valid number.';
	@override String get heightOutOfRangeMetric => 'Enter a height between 100 – 250 cm.';
	@override String get heightOutOfRangeImperial => 'Enter a height between 3.28 – 8.20 ft.';
	@override String get weightOutOfRangeMetric => 'Enter a weight between 30 – 300 kg.';
	@override String get weightOutOfRangeImperial => 'Enter a weight between 66.1 – 661.4 lbs.';
}

// Path: onboarding.preview.muscles
class _Translations$onboarding$preview$muscles$en extends Translations$onboarding$preview$muscles$id {
	_Translations$onboarding$preview$muscles$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get quads => 'Quads';
	@override String get chest => 'Chest';
	@override String get back => 'Back';
	@override String get shoulders => 'Shoulders';
	@override String get core => 'Core';
	@override String get hamstrings => 'Hamstrings';
	@override String get glutes => 'Glutes';
	@override String get calves => 'Calves';
	@override String get biceps => 'Biceps';
	@override String get triceps => 'Triceps';
	@override String get mobility => 'Mobility';
}

// Path: onboarding.preview.equipment
class _Translations$onboarding$preview$equipment$en extends Translations$onboarding$preview$equipment$id {
	_Translations$onboarding$preview$equipment$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get barbell => 'Barbell';
	@override String get cable => 'Cable';
	@override String get dumbbell => 'DB';
	@override String get machine => 'Machine';
	@override String get bodyweight => 'Bodyweight';
}

// Path: onboarding.preview.equipmentDetail
class _Translations$onboarding$preview$equipmentDetail$en extends Translations$onboarding$preview$equipmentDetail$id {
	_Translations$onboarding$preview$equipmentDetail$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get barbellCompound => 'Barbell Compound';
	@override String get barbellIsolation => 'Barbell Isolation';
	@override String get cableMachine => 'Cable Machine';
	@override String get dumbbellCompound => 'Dumbbell Compound';
	@override String get dumbbellIsolation => 'Dumbbell Isolation';
	@override String get machineCompound => 'Machine Compound';
	@override String get machineIsolation => 'Machine Isolation';
	@override String get bodyweight => 'Bodyweight';
}

// Path: onboarding.preview.dayAbbrev
class _Translations$onboarding$preview$dayAbbrev$en extends Translations$onboarding$preview$dayAbbrev$id {
	_Translations$onboarding$preview$dayAbbrev$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get mon => 'MON';
	@override String get tue => 'TUE';
	@override String get wed => 'WED';
	@override String get thu => 'THU';
	@override String get fri => 'FRI';
	@override String get sat => 'SAT';
	@override String get sun => 'SUN';
}

// Path: onboarding.preview.goalChip
class _Translations$onboarding$preview$goalChip$en extends Translations$onboarding$preview$goalChip$id {
	_Translations$onboarding$preview$goalChip$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get bulking => 'Bulking';
	@override String get cutting => 'Cutting';
	@override String get custom => 'Build My Own';
}

// Path: onboarding.preview.levelChip
class _Translations$onboarding$preview$levelChip$en extends Translations$onboarding$preview$levelChip$id {
	_Translations$onboarding$preview$levelChip$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get beginner => 'Beginner';
	@override String get intermediate => 'Intermediate';
	@override String get advanced => 'Advanced';
}

// Path: onboarding.preview.titles
class _Translations$onboarding$preview$titles$en extends Translations$onboarding$preview$titles$id {
	_Translations$onboarding$preview$titles$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get fullBodyFoundation => 'FULL BODY\nFOUNDATION.';
	@override String get fullBodyEssentials => 'FULL BODY\nESSENTIALS.';
	@override String get fullBodyConditioning => 'FULL BODY\nCONDITIONING.';
	@override String get upperLowerStrength => 'UPPER / LOWER\nSTRENGTH.';
	@override String get upperLowerCut => 'UPPER / LOWER\nDEFINITION.';
	@override String get hybridPplSplit => 'UPPER LOWER\n+ PPL.';
	@override String get pushPullLegs => 'PUSH PULL\nLEGS.';
	@override String get pplActiveRecovery => 'PPL + ACTIVE\nRECOVERY.';
}

// Path: onboarding.preview.sessionFocus
class _Translations$onboarding$preview$sessionFocus$en extends Translations$onboarding$preview$sessionFocus$id {
	_Translations$onboarding$preview$sessionFocus$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get fullBodySquatPush => 'Full Body — Squat & Push Focus';
	@override String get fullBodyHingeOverhead => 'Full Body — Hinge & Overhead Focus';
	@override String get fullBodyLegsIncline => 'Full Body — Legs & Incline Focus';
	@override String get upperStrength => 'Upper Body — Push & Pull Strength';
	@override String get lowerStrength => 'Lower Body — Squat & Hinge';
	@override String get upperHypertrophy => 'Upper Body — Volume & Shoulders';
	@override String get lowerHypertrophy => 'Lower Body — Quads, Glutes & Core';
	@override String get pushFocus => 'Push — Chest, Shoulders & Triceps';
	@override String get pullFocus => 'Pull — Back, Rear Delts & Biceps';
	@override String get legsFocus => 'Legs — Quads, Hamstrings & Calves';
	@override String get activeRecovery => 'Active Recovery — Mobility & Core';
}

// Path: onboarding.builder.dayShortTitle
class _Translations$onboarding$builder$dayShortTitle$en extends Translations$onboarding$builder$dayShortTitle$id {
	_Translations$onboarding$builder$dayShortTitle$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get mon => 'Mon';
	@override String get tue => 'Tue';
	@override String get wed => 'Wed';
	@override String get thu => 'Thu';
	@override String get fri => 'Fri';
	@override String get sat => 'Sat';
	@override String get sun => 'Sun';
}

// Path: onboarding.builder.titlesInline
class _Translations$onboarding$builder$titlesInline$en extends Translations$onboarding$builder$titlesInline$id {
	_Translations$onboarding$builder$titlesInline$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get fullBodyFoundation => 'Full Body Foundation';
	@override String get fullBodyEssentials => 'Full Body Essentials';
	@override String get fullBodyConditioning => 'Full Body Conditioning';
	@override String get upperLowerStrength => 'Upper / Lower Strength';
	@override String get upperLowerCut => 'Upper / Lower Definition';
	@override String get hybridPplSplit => 'Upper Lower + PPL';
	@override String get pushPullLegs => 'Push Pull Legs';
	@override String get pplActiveRecovery => 'PPL + Active Recovery';
}

// Path: onboarding.catalogPicker.categories
class _Translations$onboarding$catalogPicker$categories$en extends Translations$onboarding$catalogPicker$categories$id {
	_Translations$onboarding$catalogPicker$categories$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get all => 'All';
	@override String get chest => 'Chest';
	@override String get back => 'Back';
	@override String get legs => 'Legs';
	@override String get shoulders => 'Shoulders';
	@override String get arms => 'Arms';
	@override String get core => 'Core';
}

// Path: onboarding.schedule.dayShort
class _Translations$onboarding$schedule$dayShort$en extends Translations$onboarding$schedule$dayShort$id {
	_Translations$onboarding$schedule$dayShort$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get mon => 'M';
	@override String get tue => 'T';
	@override String get wed => 'W';
	@override String get thu => 'T';
	@override String get fri => 'F';
	@override String get sat => 'S';
	@override String get sun => 'S';
}

// Path: onboarding.schedule.dayFull
class _Translations$onboarding$schedule$dayFull$en extends Translations$onboarding$schedule$dayFull$id {
	_Translations$onboarding$schedule$dayFull$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get mon => 'Monday';
	@override String get tue => 'Tuesday';
	@override String get wed => 'Wednesday';
	@override String get thu => 'Thursday';
	@override String get fri => 'Friday';
	@override String get sat => 'Saturday';
	@override String get sun => 'Sunday';
}

// Path: onboarding.schedule.splits
class _Translations$onboarding$schedule$splits$en extends Translations$onboarding$schedule$splits$id {
	_Translations$onboarding$schedule$splits$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get oneDayFullBody => '1-DAY FULL BODY';
	@override String get twoDayFullBody => '2-DAY FULL BODY';
	@override String get threeDayFullBody => '3-DAY FULL BODY';
	@override String get fourDayUpperLower => '4-DAY UPPER / LOWER';
	@override String get fiveDayUpperLowerPpl => '5-DAY UPPER / LOWER + PPL';
	@override String get sixDayPpl => '6-DAY PUSH / PULL / LEGS';
	@override String get sevenDayPplActiveRecovery => '6-DAY PPL + ACTIVE RECOVERY';
}

// Path: onboarding.schedule.goalLower
class _Translations$onboarding$schedule$goalLower$en extends Translations$onboarding$schedule$goalLower$id {
	_Translations$onboarding$schedule$goalLower$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get bulking => 'bulking';
	@override String get cutting => 'cutting';
}

// Path: onboarding.schedule.levelLower
class _Translations$onboarding$schedule$levelLower$en extends Translations$onboarding$schedule$levelLower$id {
	_Translations$onboarding$schedule$levelLower$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get beginner => 'beginner';
	@override String get intermediate => 'intermediate';
	@override String get advanced => 'advanced';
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
			'onboarding.skip' => 'Skip',
			'onboarding.continueAction' => 'Continue',
			'onboarding.stepOptional' => ({required Object current, required Object total}) => 'STEP ${current} OF ${total} · OPTIONAL',
			'onboarding.stepTrainingDirection' => ({required Object current, required Object total}) => 'STEP ${current} OF ${total} · TRAINING DIRECTION',
			'onboarding.stepExperienceLevel' => ({required Object current, required Object total}) => 'STEP ${current} OF ${total} · EXPERIENCE LEVEL',
			'onboarding.stepWeeklySchedule' => ({required Object current, required Object total}) => 'STEP ${current} OF ${total} · WEEKLY TARGET & DAYS',
			'onboarding.stepRecommendedProgram' => ({required Object current, required Object total}) => 'STEP ${current} OF ${total} · RECOMMENDED PROGRAM',
			'onboarding.preview.daysPerWeekChip' => ({required Object days}) => '${days} Days / Wk',
			'onboarding.preview.sessionLabel' => ({required Object day, required Object letter}) => '${day} · SESSION ${letter}',
			'onboarding.preview.sessionMeta' => ({required Object count, required Object restSeconds}) => '${count} exercises · ${restSeconds}s rest',
			'onboarding.preview.moreExercises' => ({required Object count}) => '+ ${count} more',
			'onboarding.preview.restDurationShort' => ({required Object restSeconds}) => '${restSeconds}s rest',
			'onboarding.preview.disclaimer' => 'General training guide only — not medical advice. Start light and prioritize proper technique.',
			'onboarding.preview.startProgram' => 'Start This Program',
			'onboarding.preview.customizePlan' => 'Customize This Plan',
			'onboarding.preview.exercisesCountPill' => ({required Object count}) => '${count} Exercises',
			'onboarding.preview.totalSetsPill' => ({required Object sets}) => '${sets} Total Sets',
			'onboarding.preview.estimatedMinutesPill' => ({required Object minutes}) => '~${minutes} min',
			'onboarding.preview.guideButton' => 'Guide',
			'onboarding.preview.guideComingSoon' => ({required Object name}) => 'Exercise guide for ${name} will be available in the full catalog.',
			'onboarding.preview.customizeSession' => 'Customize This Session',
			'onboarding.preview.closeSheetSemantics' => 'Close session details',
			'onboarding.preview.muscles.quads' => 'Quads',
			'onboarding.preview.muscles.chest' => 'Chest',
			'onboarding.preview.muscles.back' => 'Back',
			'onboarding.preview.muscles.shoulders' => 'Shoulders',
			'onboarding.preview.muscles.core' => 'Core',
			'onboarding.preview.muscles.hamstrings' => 'Hamstrings',
			'onboarding.preview.muscles.glutes' => 'Glutes',
			'onboarding.preview.muscles.calves' => 'Calves',
			'onboarding.preview.muscles.biceps' => 'Biceps',
			'onboarding.preview.muscles.triceps' => 'Triceps',
			'onboarding.preview.muscles.mobility' => 'Mobility',
			'onboarding.preview.equipment.barbell' => 'Barbell',
			'onboarding.preview.equipment.cable' => 'Cable',
			'onboarding.preview.equipment.dumbbell' => 'DB',
			'onboarding.preview.equipment.machine' => 'Machine',
			'onboarding.preview.equipment.bodyweight' => 'Bodyweight',
			'onboarding.preview.equipmentDetail.barbellCompound' => 'Barbell Compound',
			'onboarding.preview.equipmentDetail.barbellIsolation' => 'Barbell Isolation',
			'onboarding.preview.equipmentDetail.cableMachine' => 'Cable Machine',
			'onboarding.preview.equipmentDetail.dumbbellCompound' => 'Dumbbell Compound',
			'onboarding.preview.equipmentDetail.dumbbellIsolation' => 'Dumbbell Isolation',
			'onboarding.preview.equipmentDetail.machineCompound' => 'Machine Compound',
			'onboarding.preview.equipmentDetail.machineIsolation' => 'Machine Isolation',
			'onboarding.preview.equipmentDetail.bodyweight' => 'Bodyweight',
			'onboarding.preview.dayAbbrev.mon' => 'MON',
			'onboarding.preview.dayAbbrev.tue' => 'TUE',
			'onboarding.preview.dayAbbrev.wed' => 'WED',
			'onboarding.preview.dayAbbrev.thu' => 'THU',
			'onboarding.preview.dayAbbrev.fri' => 'FRI',
			'onboarding.preview.dayAbbrev.sat' => 'SAT',
			'onboarding.preview.dayAbbrev.sun' => 'SUN',
			'onboarding.preview.goalChip.bulking' => 'Bulking',
			'onboarding.preview.goalChip.cutting' => 'Cutting',
			'onboarding.preview.goalChip.custom' => 'Build My Own',
			'onboarding.preview.levelChip.beginner' => 'Beginner',
			'onboarding.preview.levelChip.intermediate' => 'Intermediate',
			'onboarding.preview.levelChip.advanced' => 'Advanced',
			'onboarding.preview.titles.fullBodyFoundation' => 'FULL BODY\nFOUNDATION.',
			'onboarding.preview.titles.fullBodyEssentials' => 'FULL BODY\nESSENTIALS.',
			'onboarding.preview.titles.fullBodyConditioning' => 'FULL BODY\nCONDITIONING.',
			'onboarding.preview.titles.upperLowerStrength' => 'UPPER / LOWER\nSTRENGTH.',
			'onboarding.preview.titles.upperLowerCut' => 'UPPER / LOWER\nDEFINITION.',
			'onboarding.preview.titles.hybridPplSplit' => 'UPPER LOWER\n+ PPL.',
			'onboarding.preview.titles.pushPullLegs' => 'PUSH PULL\nLEGS.',
			'onboarding.preview.titles.pplActiveRecovery' => 'PPL + ACTIVE\nRECOVERY.',
			'onboarding.preview.sessionFocus.fullBodySquatPush' => 'Full Body — Squat & Push Focus',
			'onboarding.preview.sessionFocus.fullBodyHingeOverhead' => 'Full Body — Hinge & Overhead Focus',
			'onboarding.preview.sessionFocus.fullBodyLegsIncline' => 'Full Body — Legs & Incline Focus',
			'onboarding.preview.sessionFocus.upperStrength' => 'Upper Body — Push & Pull Strength',
			'onboarding.preview.sessionFocus.lowerStrength' => 'Lower Body — Squat & Hinge',
			'onboarding.preview.sessionFocus.upperHypertrophy' => 'Upper Body — Volume & Shoulders',
			'onboarding.preview.sessionFocus.lowerHypertrophy' => 'Lower Body — Quads, Glutes & Core',
			'onboarding.preview.sessionFocus.pushFocus' => 'Push — Chest, Shoulders & Triceps',
			'onboarding.preview.sessionFocus.pullFocus' => 'Pull — Back, Rear Delts & Biceps',
			'onboarding.preview.sessionFocus.legsFocus' => 'Legs — Quads, Hamstrings & Calves',
			'onboarding.preview.sessionFocus.activeRecovery' => 'Active Recovery — Mobility & Core',
			'onboarding.welcome.title' => 'WELCOME\nTO EIDARA.',
			'onboarding.welcome.subtitle' => 'Become who you choose to be. Your training plan, offline logging, and weekly streak are ready.',
			'onboarding.welcome.goalLabel' => 'GOAL',
			'onboarding.welcome.targetLabel' => 'TARGET',
			'onboarding.welcome.goalFlexible' => 'Flexible',
			'onboarding.welcome.targetPerWeek' => ({required Object days}) => '${days}× / week',
			'onboarding.welcome.footerNote' => 'You can change your goal, schedule, or units anytime.',
			'onboarding.welcome.goToDashboard' => 'Go to Dashboard',
			'onboarding.builder.screenTitle' => 'PROGRAM BUILDER',
			'onboarding.builder.programNameLabel' => 'PROGRAM NAME',
			'onboarding.builder.customCopyMeta' => ({required Object count}) => '${count}× / wk · Custom Copy',
			'onboarding.builder.copyNameTemplate' => ({required Object title}) => '${title} (Copy)',
			'onboarding.builder.editAction' => 'Edit',
			'onboarding.builder.doneAction' => 'Done',
			'onboarding.builder.dayTabLabel' => ({required Object day, required Object letter}) => '${day} · ${letter}',
			'onboarding.builder.addDay' => '+ Day',
			'onboarding.builder.exercisesCount' => ({required Object count}) => '${count} exercises',
			'onboarding.builder.setsLabel' => 'SETS',
			'onboarding.builder.repsLabel' => 'REPS',
			'onboarding.builder.loadLabel' => 'LOAD',
			'onboarding.builder.estBadge' => 'EST.',
			'onboarding.builder.restLabel' => 'REST',
			'onboarding.builder.bodyweightShort' => 'BW',
			'onboarding.builder.reorderHint' => ({required Object count}) => '${count} exercises · Drag ⋮⋮ to reorder or tap a cell to edit',
			'onboarding.builder.addExerciseFromCatalog' => '+ Add Exercise from Catalog',
			'onboarding.builder.saveAndActivate' => 'Save & Activate Program',
			'onboarding.builder.footerNote' => 'Est. loads are calibrated from your profile · Editable anytime',
			'onboarding.builder.moreOptionsSemantics' => 'More program options',
			'onboarding.builder.removeExerciseSemantics' => ({required Object name}) => 'Remove ${name}',
			'onboarding.builder.resetToRecommended' => 'Reset to Recommended',
			'onboarding.builder.deleteSession' => 'Remove Current Day',
			'onboarding.builder.optionsEyebrow' => 'SESSION & PROGRAM OPTIONS',
			'onboarding.builder.optionsSessionHeader' => ({required Object dayTab, required Object title}) => '${dayTab} — ${title}',
			'onboarding.builder.renameSessionTitle' => 'Rename Session',
			'onboarding.builder.renameSessionSubtitle' => 'Change title or assigned training day',
			'onboarding.builder.duplicateSessionTitle' => 'Duplicate Session',
			'onboarding.builder.duplicateSessionSubtitle' => 'Copy exercises, sets, and rest timers',
			'onboarding.builder.recalculateLoadsTitle' => 'Recalculate Est. Loads',
			'onboarding.builder.recalculateLoadsSubtitle' => 'Refresh starting weights from profile',
			'onboarding.builder.recalculateLoadsDone' => 'Estimated starting loads refreshed.',
			'onboarding.builder.resetDefaultsTitle' => 'Reset to Template Defaults',
			'onboarding.builder.resetDefaultsSubtitle' => 'Restore original exercises & targets',
			'onboarding.builder.deleteSessionTitle' => ({required Object dayTab}) => 'Delete Session (${dayTab})',
			'onboarding.builder.deleteSessionSubtitle' => 'Requires at least 1 session in program',
			'onboarding.builder.discardChangesTitle' => 'Discard Changes',
			'onboarding.builder.discardChangesSubtitle' => 'Exit builder without saving draft',
			'onboarding.builder.sessionTitleLabel' => 'Session Title',
			'onboarding.builder.assignedDayLabel' => 'Assigned Training Day',
			'onboarding.builder.closeOptionsSemantics' => 'Close options',
			'onboarding.builder.editExerciseTitle' => 'EDIT EXERCISE',
			'onboarding.builder.loadKgLabel' => 'Starting Load (kg)',
			'onboarding.builder.loadOptionalHint' => 'Leave empty for bodyweight',
			'onboarding.builder.applyChanges' => 'Apply Changes',
			'onboarding.builder.cancelAction' => 'Cancel',
			'onboarding.builder.catalogTitle' => 'EXERCISE CATALOG',
			'onboarding.builder.catalogSearchHint' => 'Search exercises...',
			'onboarding.builder.catalogEmpty' => 'No exercises match your search.',
			'onboarding.builder.emptySessionHint' => 'No exercises in this session yet. Add at least one exercise to save.',
			'onboarding.builder.validationNameEmpty' => 'Please enter a program name.',
			'onboarding.builder.validationEmptySession' => 'Every session must have at least one exercise.',
			'onboarding.builder.dayShortTitle.mon' => 'Mon',
			'onboarding.builder.dayShortTitle.tue' => 'Tue',
			'onboarding.builder.dayShortTitle.wed' => 'Wed',
			'onboarding.builder.dayShortTitle.thu' => 'Thu',
			'onboarding.builder.dayShortTitle.fri' => 'Fri',
			'onboarding.builder.dayShortTitle.sat' => 'Sat',
			'onboarding.builder.dayShortTitle.sun' => 'Sun',
			'onboarding.builder.titlesInline.fullBodyFoundation' => 'Full Body Foundation',
			'onboarding.builder.titlesInline.fullBodyEssentials' => 'Full Body Essentials',
			'onboarding.builder.titlesInline.fullBodyConditioning' => 'Full Body Conditioning',
			'onboarding.builder.titlesInline.upperLowerStrength' => 'Upper / Lower Strength',
			'onboarding.builder.titlesInline.upperLowerCut' => 'Upper / Lower Definition',
			'onboarding.builder.titlesInline.hybridPplSplit' => 'Upper Lower + PPL',
			'onboarding.builder.titlesInline.pushPullLegs' => 'Push Pull Legs',
			'onboarding.builder.titlesInline.pplActiveRecovery' => 'PPL + Active Recovery',
			'onboarding.catalogPicker.screenTitle' => 'ADD EXERCISE',
			'onboarding.catalogPicker.resetAction' => 'Reset',
			'onboarding.catalogPicker.closeSemantics' => 'Close exercise catalog',
			'onboarding.catalogPicker.searchHint' => 'Search name or synonym (e.g. RDL, chest)...',
			'onboarding.catalogPicker.categories.all' => 'All',
			'onboarding.catalogPicker.categories.chest' => 'Chest',
			'onboarding.catalogPicker.categories.back' => 'Back',
			'onboarding.catalogPicker.categories.legs' => 'Legs',
			'onboarding.catalogPicker.categories.shoulders' => 'Shoulders',
			'onboarding.catalogPicker.categories.arms' => 'Arms',
			'onboarding.catalogPicker.categories.core' => 'Core',
			'onboarding.catalogPicker.filterAll' => 'All',
			'onboarding.catalogPicker.equipmentFilter' => ({required Object value}) => 'Equipment: ${value}',
			'onboarding.catalogPicker.levelFilter' => ({required Object value}) => 'Level: ${value}',
			'onboarding.catalogPicker.typeFilter' => ({required Object value}) => 'Type: ${value}',
			'onboarding.catalogPicker.typeCompound' => 'Compound',
			'onboarding.catalogPicker.typeIsolation' => 'Isolation',
			'onboarding.catalogPicker.trackingLoad' => 'Load',
			'onboarding.catalogPicker.trackingBw' => 'BW',
			'onboarding.catalogPicker.resultsSummary' => ({required Object category, required Object count}) => '${category} · ${count} EXERCISES · OFFLINE',
			'onboarding.catalogPicker.selectedCount' => ({required Object count}) => '${count} selected',
			'onboarding.catalogPicker.inSessionBadge' => 'In Session',
			'onboarding.catalogPicker.selectExerciseSemantics' => ({required Object name}) => 'Select ${name}',
			'onboarding.catalogPicker.deselectExerciseSemantics' => ({required Object name}) => 'Deselect ${name}',
			'onboarding.catalogPicker.addSingleCta' => ({required Object session}) => 'Add 1 Exercise to ${session}',
			'onboarding.catalogPicker.addMultipleCta' => ({required Object count, required Object session}) => 'Add ${count} Exercises to ${session}',
			'onboarding.catalogPicker.selectToAddCta' => 'Select Exercises to Add',
			'onboarding.catalogPicker.footerNote' => 'Offline catalog · Tap Guide ↗ for MuscleWiki form demo',
			'onboarding.catalogPicker.emptyState' => 'No exercises match your filters.',
			'onboarding.schedule.title' => 'WEEKLY SCHEDULE.',
			'onboarding.schedule.subtitle' => 'Sets your weekly streak goal (Mon–Sun) and training reminders.',
			'onboarding.schedule.quickPresetsLabel' => 'Quick Presets',
			'onboarding.schedule.presetDays' => ({required Object days}) => '${days} Days',
			'onboarding.schedule.customLabel' => 'Custom (1–7 days)',
			'onboarding.schedule.perWeekValue' => ({required Object days}) => '${days} / wk',
			'onboarding.schedule.decreaseDaysSemantics' => 'Decrease weekly training days',
			'onboarding.schedule.increaseDaysSemantics' => 'Increase weekly training days',
			'onboarding.schedule.trainingDaysLabel' => ({required Object count}) => 'Training Days (${count} selected)',
			'onboarding.schedule.dayShort.mon' => 'M',
			'onboarding.schedule.dayShort.tue' => 'T',
			'onboarding.schedule.dayShort.wed' => 'W',
			'onboarding.schedule.dayShort.thu' => 'T',
			'onboarding.schedule.dayShort.fri' => 'F',
			'onboarding.schedule.dayShort.sat' => 'S',
			'onboarding.schedule.dayShort.sun' => 'S',
			'onboarding.schedule.dayFull.mon' => 'Monday',
			'onboarding.schedule.dayFull.tue' => 'Tuesday',
			'onboarding.schedule.dayFull.wed' => 'Wednesday',
			'onboarding.schedule.dayFull.thu' => 'Thursday',
			'onboarding.schedule.dayFull.fri' => 'Friday',
			'onboarding.schedule.dayFull.sat' => 'Saturday',
			'onboarding.schedule.dayFull.sun' => 'Sunday',
			'onboarding.schedule.recommendedSplitPrefix' => ({required Object split}) => 'RECOMMENDED SPLIT · ${split}',
			'onboarding.schedule.splits.oneDayFullBody' => '1-DAY FULL BODY',
			'onboarding.schedule.splits.twoDayFullBody' => '2-DAY FULL BODY',
			'onboarding.schedule.splits.threeDayFullBody' => '3-DAY FULL BODY',
			'onboarding.schedule.splits.fourDayUpperLower' => '4-DAY UPPER / LOWER',
			'onboarding.schedule.splits.fiveDayUpperLowerPpl' => '5-DAY UPPER / LOWER + PPL',
			'onboarding.schedule.splits.sixDayPpl' => '6-DAY PUSH / PULL / LEGS',
			'onboarding.schedule.splits.sevenDayPplActiveRecovery' => '6-DAY PPL + ACTIVE RECOVERY',
			'onboarding.schedule.splitDescriptionWithContext' => ({required Object level, required Object goal}) => 'Optimal recovery spacing for ${level} ${goal}. Training on another day still counts toward your weekly target.',
			'onboarding.schedule.splitDescriptionCustom' => 'Custom weekly training target. Training on another day still counts toward your weekly target.',
			'onboarding.schedule.splitDescriptionFallback' => 'Optimal recovery spacing for your weekly routine. Training on another day still counts toward your weekly target.',
			'onboarding.schedule.goalLower.bulking' => 'bulking',
			'onboarding.schedule.goalLower.cutting' => 'cutting',
			'onboarding.schedule.levelLower.beginner' => 'beginner',
			'onboarding.schedule.levelLower.intermediate' => 'intermediate',
			'onboarding.schedule.levelLower.advanced' => 'advanced',
			'onboarding.schedule.generatePlan' => 'Generate My Plan',
			'onboarding.level.title' => 'YOUR EXPERIENCE.',
			'onboarding.level.subtitle' => 'Used to calibrate weekly volume, recovery, and exercise complexity.',
			'onboarding.level.beginnerTitle' => 'Beginner',
			'onboarding.level.beginnerDuration' => 'New or under 6 months',
			'onboarding.level.beginnerDescription' => 'Guided fundamental movements, clear rest timers, and steady progression.',
			'onboarding.level.intermediateTitle' => 'Intermediate',
			'onboarding.level.intermediateDuration' => '6 to 24 months consistent lifting',
			'onboarding.level.intermediateDescription' => 'Balanced compound & isolation volume across multi-day splits.',
			'onboarding.level.advancedTitle' => 'Advanced',
			'onboarding.level.advancedDuration' => '2+ years structured training',
			'onboarding.level.advancedDescription' => 'Higher weekly set volume and targeted muscle-group specialization.',
			'onboarding.goal.title' => 'CHOOSE YOUR GOAL.',
			'onboarding.goal.subtitle' => 'Pick a guided program template, or build your own split from scratch.',
			'onboarding.goal.bulkingTitle' => 'Bulking',
			'onboarding.goal.bulkingDescription' => 'Build muscle mass & strength with progressive overload splits.',
			'onboarding.goal.bulkingTag' => 'Hypertrophy · Progressive Overload',
			'onboarding.goal.cuttingTitle' => 'Cutting',
			'onboarding.goal.cuttingDescription' => 'Preserve lean strength while training at sustainable volume.',
			'onboarding.goal.cuttingTag' => 'Strength Retention · High Output',
			'onboarding.goal.customTitle' => 'Build My Own',
			'onboarding.goal.customDescription' => 'Create custom sessions, exercises, sets, reps, and rest timers.',
			'onboarding.goal.customTag' => 'Custom Program Builder',
			'onboarding.profile.title' => 'YOUR PROFILE.',
			'onboarding.profile.subtitle' => 'Optional — helps estimate conservative starting weights. Edit or clear anytime.',
			'onboarding.profile.unitsLabel' => 'Units',
			'onboarding.profile.metricOption' => 'Metric (cm / kg)',
			'onboarding.profile.imperialOption' => 'Imperial (ft / lbs)',
			'onboarding.profile.genderLabel' => 'Gender (Optional)',
			'onboarding.profile.genderMale' => 'Male',
			'onboarding.profile.genderFemale' => 'Female',
			'onboarding.profile.genderSkip' => 'Skip',
			'onboarding.profile.heightLabel' => 'Height (Optional)',
			'onboarding.profile.weightLabel' => 'Weight (Optional)',
			'onboarding.profile.unitCm' => 'cm',
			'onboarding.profile.unitFt' => 'ft',
			'onboarding.profile.unitKg' => 'kg',
			'onboarding.profile.unitLbs' => 'lbs',
			'onboarding.profile.privacyNote' => 'Stored privately on your device. Used only for weight estimates.',
			'onboarding.profile.invalidNumber' => 'Please enter a valid number.',
			'onboarding.profile.heightOutOfRangeMetric' => 'Enter a height between 100 – 250 cm.',
			'onboarding.profile.heightOutOfRangeImperial' => 'Enter a height between 3.28 – 8.20 ft.',
			'onboarding.profile.weightOutOfRangeMetric' => 'Enter a weight between 30 – 300 kg.',
			'onboarding.profile.weightOutOfRangeImperial' => 'Enter a weight between 66.1 – 661.4 lbs.',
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
