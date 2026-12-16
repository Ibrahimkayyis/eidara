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
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart';
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

class _MockDiagnosticsRepository extends Mock
    implements SkeletonDiagnosticsRepository;

class _MockNotificationService extends Mock
    implements LocalNotificationService;

void main() {
  late _MockAuthRepository authRepository;
  late _MockDiagnosticsRepository diagnosticsRepository;
  late AppSettingsCubit settingsCubit;
  late AppRouter router;
  late NotificationScheduler scheduler;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    authRepository = _MockAuthRepository();
    diagnosticsRepository = _MockDiagnosticsRepository();
    settingsCubit = AppSettingsCubit(PreferencesService(prefs));
    router = AppRouter(AuthGuard(authRepository));
    scheduler = NotificationScheduler(_MockNotificationService());

    when(() => diagnosticsRepository.readLocalTestWorkouts(any())).thenAnswer(
      (_) async => const Success(LocalHiveSummary(count: 0)),
    );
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
          diagnosticsRepository: diagnosticsRepository,
          notificationScheduler: scheduler,
          flavorConfig: FlavorConfig.dev,
        ),
      );
      await settingsCubit.setLocale(AppLocale.id);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('EIDARA'), findsOneWidget);

      // Scroll past the 2.0x-scaled display hero to reach the form header.
      await tester.drag(find.byType(ListView), const Offset(0, -450));
      await tester.pump();
      expect(find.text('MASUK KE EIDARA'), findsOneWidget);

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme?.colorScheme.primary, const Color(0xFF111111));

      // Live locale & theme switching without restart (FR-078, FR-090).
      await settingsCubit.setLocale(AppLocale.en);
      await settingsCubit.setThemeMode(ThemeMode.dark);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('SIGN IN TO EIDARA'), findsOneWidget);
      final updatedApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(updatedApp.themeMode, ThemeMode.dark);

      // Restore base locale while TranslationProvider is mounted.
      await settingsCubit.setLocale(AppLocale.id);
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Authenticated user lands on SkeletonHomeScreen', (tester) async {
    when(() => authRepository.currentUser).thenReturn(
      const AuthUser(uid: 'u1', email: 'test@eidara.app'),
    );

    await tester.pumpWidget(
      App(
        router: router,
        settingsCubit: settingsCubit,
        authRepository: authRepository,
        diagnosticsRepository: diagnosticsRepository,
        notificationScheduler: scheduler,
        flavorConfig: FlavorConfig.dev,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('VALIDASI STACK'), findsOneWidget);
    expect(find.text('Masuk sebagai: test@eidara.app'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
