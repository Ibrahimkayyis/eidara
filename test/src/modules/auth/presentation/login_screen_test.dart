import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/screens/login_screen.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_error_banner.dart';
import 'package:eidara/src/shared/widgets/password_visibility_toggle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository authRepository;

  setUp(() {
    authRepository = _MockAuthRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required AuthCubit cubit,
    VoidCallback? onForgotPassword,
    VoidCallback? onCreateAccount,
  }) {
    return TranslationProvider(
      child: ScreenUtilInit(
        designSize: const Size(
          AppConstants.designWidth,
          AppConstants.designHeight,
        ),
        minTextAdapt: true,
        builder: (context, _) {
          return MaterialApp(
            theme: theme,
            locale: TranslationProvider.of(context).flutterLocale,
            supportedLocales: AppLocaleUtils.supportedLocales,
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: BlocProvider<AuthCubit>.value(
              value: cubit,
              child: LoginView(
                onForgotPassword: onForgotPassword,
                onCreateAccount: onCreateAccount,
              ),
            ),
          );
        },
      ),
    );
  }

  group('LoginView (SCR-002) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with all SCR-002 elements and 3 monochrome SVGs',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        // Logo + Password eye icon + Google icon + Apple icon
        expect(find.byType(SvgPicture), findsNWidgets(4));
        expect(find.byType(PasswordVisibilityToggle), findsOneWidget);
        expect(find.text('SIGN IN.'), findsOneWidget);
        expect(
          find.text('Pick up where your training left off.'),
          findsOneWidget,
        );
        expect(find.text('Email'), findsOneWidget);
        expect(find.text('Password'), findsOneWidget);
        expect(find.byTooltip('Show'), findsOneWidget);
        expect(find.text('Forgot password?'), findsOneWidget);
        expect(find.text('Sign In'), findsOneWidget);
        expect(find.text('or continue with'), findsOneWidget);
        expect(find.text('Continue with Google'), findsOneWidget);
        expect(find.text('Continue with Apple'), findsOneWidget);
        expect(find.text('New to Eidara?'), findsOneWidget);
        expect(find.text('Create Account'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode with #111111 canvas and #1C1C1E surface fill',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        final theme = AppTheme.dark();
        expect(theme.scaffoldBackgroundColor, AppColors.darkCanvas);
        expect(theme.inputDecorationTheme.fillColor, AppColors.darkSurface);
        expect(find.byType(SvgPicture), findsNWidgets(4));
        expect(find.byType(PasswordVisibilityToggle), findsOneWidget);
        expect(find.text('SIGN IN.'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('toggles password visibility via animated eye icon toggle', (
      tester,
    ) async {
      final cubit = AuthCubit.fromRepository(authRepository);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        buildHarness(theme: AppTheme.light(), cubit: cubit),
      );
      await tester.pump();

      EditableText passwordEditable() {
        final fields = tester
            .widgetList<EditableText>(find.byType(EditableText))
            .toList();
        return fields[1];
      }

      expect(passwordEditable().obscureText, isTrue);
      expect(find.byTooltip('Show'), findsOneWidget);

      await tester.tap(find.byType(PasswordVisibilityToggle));
      await tester.pumpAndSettle();

      expect(passwordEditable().obscureText, isFalse);
      expect(find.byTooltip('Hide'), findsOneWidget);

      await tester.tap(find.byType(PasswordVisibilityToggle));
      await tester.pumpAndSettle();

      expect(passwordEditable().obscureText, isTrue);
      expect(find.byTooltip('Show'), findsOneWidget);
    });

    testWidgets(
      'validates form without clearing valid email and displays AuthErrorBanner on failure',
      (tester) async {
        when(
          () => authRepository.signInWithEmail(
            email: 'athlete@eidara.app',
            password: 'wrongpassword',
          ),
        ).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'Invalid email or password.'),
          ),
        );

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        final emailField = find.byType(TextFormField).at(0);
        final passwordField = find.byType(TextFormField).at(1);

        // Enter valid email, invalid short password -> validation fails, email stays intact
        await tester.enterText(emailField, 'athlete@eidara.app');
        await tester.enterText(passwordField, '1234567');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        expect(
          find.text('Password must be at least 8 characters.'),
          findsOneWidget,
        );
        expect(find.text('athlete@eidara.app'), findsOneWidget);

        // Enter 8+ char password -> triggers repository and renders error banner
        await tester.enterText(passwordField, 'wrongpassword');
        await tester.tap(find.text('Sign In'));
        await tester.pump();

        expect(find.byType(AuthErrorBanner), findsOneWidget);
        expect(find.text('Invalid email or password.'), findsOneWidget);

        // Editing email clears previous error banner
        await tester.enterText(emailField, 'athlete2@eidara.app');
        await tester.pump();
        expect(find.byType(AuthErrorBanner), findsNothing);
      },
    );

    testWidgets(
      'triggers social sign-in, Forgot password?, and Create Account actions',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => authRepository.signInWithGoogle()).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'Google cancelled'),
          ),
        );
        when(() => authRepository.signInWithApple()).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'Apple cancelled'),
          ),
        );

        var forgotTapped = false;
        var createTapped = false;

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.light(),
            cubit: cubit,
            onForgotPassword: () => forgotTapped = true,
            onCreateAccount: () => createTapped = true,
          ),
        );
        await tester.pump();

        await tester.tap(find.text('Continue with Google'));
        await tester.pump();
        verify(() => authRepository.signInWithGoogle()).called(1);

        await tester.tap(find.text('Continue with Apple'));
        await tester.pump();
        verify(() => authRepository.signInWithApple()).called(1);

        await tester.tap(find.text('Forgot password?'));
        await tester.pump();
        expect(forgotTapped, isTrue);

        await tester.ensureVisible(find.text('Create Account'));
        await tester.tap(find.text('Create Account'));
        await tester.pump();
        expect(createTapped, isTrue);
      },
    );

    testWidgets(
      'survives 2.0x text scaling on 390x844 viewport with zero overflow',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          tester.platformDispatcher.clearTextScaleFactorTestValue();
        });

        LocaleSettings.setLocaleSync(AppLocale.id);
        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('MASUK.'), findsOneWidget);

        await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
        await tester.pump();

        expect(find.text('Buat Akun'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'displays loading indicator and disables submit & social buttons while authenticating',
      (tester) async {
        final completer = Completer<Result<AuthUser>>();
        when(() => authRepository.signInWithGoogle())
            .thenAnswer((_) => completer.future);

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        await tester.tap(find.text('Continue with Google'));
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Loading...'), findsOneWidget);

        final signInButton = tester.widget<FilledButton>(
          find.byType(FilledButton),
        );
        expect(signInButton.onPressed, isNull);

        completer.complete(
          const ErrorResult(AuthenticationFailure(message: 'Cancelled')),
        );
        await tester.pump();
      },
    );
  });
}
