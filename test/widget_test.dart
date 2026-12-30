import 'package:eidara/app.dart';
import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/notifications/local_notification_service.dart';
import 'package:eidara/src/core/notifications/notification_scheduler.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/router/app_router.dart';
import 'package:eidara/src/core/router/guards/auth_guard.dart';
import 'package:eidara/src/core/storage/preferences/preferences_service.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart';
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

class _MockOnboardingProfileRepository extends Mock
    implements OnboardingProfileRepository;

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

class _MockDiagnosticsRepository extends Mock
    implements SkeletonDiagnosticsRepository;

class _MockNotificationService extends Mock implements LocalNotificationService;

void main() {
  late _MockAuthRepository authRepository;
  late _MockOnboardingProfileRepository onboardingProfileRepository;
  late _MockTrainingSetupRepository trainingSetupRepository;
  late _MockDiagnosticsRepository diagnosticsRepository;
  late AppSettingsCubit settingsCubit;
  late AppRouter router;
  late NotificationScheduler scheduler;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    authRepository = _MockAuthRepository();
    onboardingProfileRepository = _MockOnboardingProfileRepository();
    trainingSetupRepository = _MockTrainingSetupRepository();
    diagnosticsRepository = _MockDiagnosticsRepository();
    settingsCubit = AppSettingsCubit(PreferencesService(prefs));
    router = AppRouter(AuthGuard(authRepository));
    scheduler = NotificationScheduler(_MockNotificationService());

    when(() => diagnosticsRepository.readLocalTestWorkouts(any()))
        .thenAnswer((_) async => const Success(LocalHiveSummary(count: 0)));
  });

  tearDown(() async {
    await settingsCubit.close();
  });

  testWidgets(
    'Unauthenticated user routes to Login, switches locale/theme, and survives 2.0x text scaling',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });

      when(() => authRepository.currentUser).thenReturn(null);

      await tester.pumpWidget(
        App(
          router: router,
          settingsCubit: settingsCubit,
          authRepository: authRepository,
          onboardingProfileRepository: onboardingProfileRepository,
          trainingSetupRepository: trainingSetupRepository,
          diagnosticsRepository: diagnosticsRepository,
          notificationScheduler: scheduler,
          flavorConfig: FlavorConfig.dev,
        ),
      );
      await settingsCubit.setLocale(AppLocale.id);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1300));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('MASUK.'), findsOneWidget);

      // Scroll through the 2.0x-scaled Login screen to verify zero overflow.
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
      await tester.pump();
      expect(find.text('Buat Akun'), findsOneWidget);

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme?.colorScheme.primary, const Color(0xFF111111));

      // Live locale & theme switching without restart (FR-078, FR-090).
      await settingsCubit.setLocale(AppLocale.en);
      await settingsCubit.setThemeMode(ThemeMode.dark);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Create Account'), findsOneWidget);
      await tester.drag(find.byType(CustomScrollView), const Offset(0, 500));
      await tester.pump();
      expect(find.text('SIGN IN.'), findsOneWidget);
      final updatedApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(updatedApp.themeMode, ThemeMode.dark);

      // Restore base locale while TranslationProvider is mounted.
      await settingsCubit.setLocale(AppLocale.id);
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Authenticated user lands on SkeletonHomeScreen', (tester) async {
    when(() => authRepository.currentUser)
        .thenReturn(const AuthUser(uid: 'u1', email: 'test@eidara.app'));

    await tester.pumpWidget(
      App(
        router: router,
        settingsCubit: settingsCubit,
        authRepository: authRepository,
        onboardingProfileRepository: onboardingProfileRepository,
        trainingSetupRepository: trainingSetupRepository,
        diagnosticsRepository: diagnosticsRepository,
        notificationScheduler: scheduler,
        flavorConfig: FlavorConfig.dev,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('VALIDASI STACK'), findsOneWidget);
    expect(find.text('Masuk sebagai: test@eidara.app'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Unauthenticated user navigates from Login to Register and back',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      when(() => authRepository.currentUser).thenReturn(null);

      await tester.pumpWidget(
        App(
          router: router,
          settingsCubit: settingsCubit,
          authRepository: authRepository,
          onboardingProfileRepository: onboardingProfileRepository,
          trainingSetupRepository: trainingSetupRepository,
          diagnosticsRepository: diagnosticsRepository,
          notificationScheduler: scheduler,
          flavorConfig: FlavorConfig.dev,
        ),
      );
      await settingsCubit.setLocale(AppLocale.id);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1300));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('MASUK.'), findsOneWidget);

      await tester.ensureVisible(find.text('Buat Akun'));
      await tester.tap(find.text('Buat Akun'));
      await tester.pumpAndSettle();

      expect(find.text('BUAT AKUN.'), findsOneWidget);

      await tester.tap(find.byTooltip('Kembali'));
      await tester.pumpAndSettle();

      expect(find.text('MASUK.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Unauthenticated user navigates from Login to Reset Password and back',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      when(() => authRepository.currentUser).thenReturn(null);

      await tester.pumpWidget(
        App(
          router: router,
          settingsCubit: settingsCubit,
          authRepository: authRepository,
          onboardingProfileRepository: onboardingProfileRepository,
          trainingSetupRepository: trainingSetupRepository,
          diagnosticsRepository: diagnosticsRepository,
          notificationScheduler: scheduler,
          flavorConfig: FlavorConfig.dev,
        ),
      );
      await settingsCubit.setLocale(AppLocale.id);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1300));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('MASUK.'), findsOneWidget);

      await tester.ensureVisible(find.text('Lupa kata sandi?'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lupa kata sandi?'));
      await tester.pumpAndSettle();

      expect(find.text('RESET KATA SANDI.'), findsOneWidget);

      await tester.ensureVisible(find.text('Kembali ke Masuk'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kembali ke Masuk'));
      await tester.pumpAndSettle();

      expect(find.text('MASUK.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
