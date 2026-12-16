import 'package:auto_route/auto_route.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/router/guards/auth_guard.dart';
import 'package:eidara/src/core/storage/preferences/preferences_service.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart';
import 'package:eidara/src/shared/cubits/app_settings_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

class _MockNavigationResolver extends Mock implements NavigationResolver;

class _MockStackRouter extends Mock implements StackRouter;

void main() {
  setUpAll(() {
    registerFallbackValue(const LoginRoute());
  });

  group('AppSettingsCubit', () {
    late PreferencesService prefsService;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      prefsService = PreferencesService(prefs);
      await LocaleSettings.setLocale(AppLocale.id);
    });

    blocTest<AppSettingsCubit, AppSettingsState>(
      'updates and persists theme mode and locale immediately',
      build: () => AppSettingsCubit(prefsService),
      act: (cubit) async {
        await cubit.setThemeMode(ThemeMode.dark);
        await cubit.setLocale(AppLocale.en);
      },
      expect: () => const [
        AppSettingsState(themeMode: ThemeMode.dark, locale: AppLocale.id),
        AppSettingsState(themeMode: ThemeMode.dark, locale: AppLocale.en),
      ],
      verify: (_) {
        expect(prefsService.getThemeMode(), ThemeMode.dark);
        expect(prefsService.getLocaleCode(), 'en');
      },
    );
  });

  group('AuthGuard', () {
    late _MockAuthRepository authRepository;
    late _MockNavigationResolver resolver;
    late _MockStackRouter router;
    late AuthGuard guard;

    setUp(() {
      authRepository = _MockAuthRepository();
      resolver = _MockNavigationResolver();
      router = _MockStackRouter();
      guard = AuthGuard(authRepository);
    });

    test('redirects unauthenticated users to LoginRoute', () {
      when(() => authRepository.currentUser).thenReturn(null);
      when(() => resolver.redirectUntil(any())).thenAnswer((_) async {});

      guard.onNavigation(resolver, router);

      verify(() => resolver.redirectUntil(const LoginRoute())).called(1);
      verifyNever(() => resolver.next());
    });

    test('allows authenticated users to proceed', () {
      when(
        () => authRepository.currentUser,
      ).thenReturn(const AuthUser(uid: 'uid-1', email: 'athlete@eidara.app'));

      guard.onNavigation(resolver, router);

      verify(() => resolver.next()).called(1);
      verifyNever(() => resolver.redirectUntil(any()));
    });
  });
}
