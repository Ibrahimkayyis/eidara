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
import 'package:eidara/src/modules/auth/presentation/screens/register_screen.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_error_banner.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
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
    VoidCallback? onBack,
    VoidCallback? onSignIn,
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
              child: RegisterView(onBack: onBack, onSignIn: onSignIn),
            ),
          );
        },
      ),
    );
  }

  group('RegisterView (SCR-003) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with all SCR-003 elements, circular back button, and 5 SVGs',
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
        expect(find.byType(AppCircularBackButton), findsOneWidget);
        // Logo + 2 password eye icons + Google + Apple
        expect(find.byType(SvgPicture), findsNWidgets(5));
        expect(find.byType(PasswordVisibilityToggle), findsNWidgets(2));
        expect(find.text('CREATE ACCOUNT.'), findsOneWidget);
        expect(find.text('Become who you choose to be.'), findsOneWidget);
        expect(find.text('Full Name'), findsOneWidget);
        expect(find.text('Email'), findsOneWidget);
        expect(find.text('Password'), findsOneWidget);
        expect(find.text('Confirm Password'), findsOneWidget);
        expect(find.text('Create Account'), findsOneWidget);
        expect(find.text('or continue with'), findsOneWidget);
        expect(find.text('Google'), findsOneWidget);
        expect(find.text('Apple'), findsOneWidget);
        expect(find.text('Already have an account?'), findsOneWidget);
        expect(find.text('Sign In'), findsOneWidget);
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
        expect(find.byType(SvgPicture), findsNWidgets(5));
        expect(find.text('CREATE ACCOUNT.'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'toggles Password and Confirm Password visibility independently',
      (tester) async {
        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        List<EditableText> editables() =>
            tester.widgetList<EditableText>(find.byType(EditableText)).toList();

        expect(editables()[2].obscureText, isTrue);
        expect(editables()[3].obscureText, isTrue);

        await tester.tap(find.byType(PasswordVisibilityToggle).at(0));
        await tester.pumpAndSettle();

        expect(editables()[2].obscureText, isFalse);
        expect(editables()[3].obscureText, isTrue);

        await tester.tap(find.byType(PasswordVisibilityToggle).at(1));
        await tester.pumpAndSettle();

        expect(editables()[2].obscureText, isFalse);
        expect(editables()[3].obscureText, isFalse);
      },
    );

    testWidgets(
      'validates all 4 fields without clearing valid input and submits fullName + email + password',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(
          () => authRepository.registerWithEmail(
            fullName: 'Alex Morgan',
            email: 'alex@eidara.app',
            password: 'strongpassword',
          ),
        ).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'Email already in use.'),
          ),
        );

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        final fullNameField = find.byType(TextFormField).at(0);
        final emailField = find.byType(TextFormField).at(1);
        final passwordField = find.byType(TextFormField).at(2);
        final confirmField = find.byType(TextFormField).at(3);

        // Invalid name, valid email, 7-char password, mismatched confirm
        await tester.enterText(fullNameField, 'A');
        await tester.enterText(emailField, 'alex@eidara.app');
        await tester.enterText(passwordField, '1234567');
        await tester.enterText(confirmField, 'different');

        await tester.ensureVisible(find.text('Create Account'));
        await tester.tap(find.text('Create Account'));
        await tester.pump();

        expect(
          find.text('Full name must be at least 2 characters.'),
          findsOneWidget,
        );
        expect(
          find.text('Password must be at least 8 characters.'),
          findsOneWidget,
        );
        expect(find.text('Passwords do not match.'), findsOneWidget);
        // Valid email was preserved
        expect(find.text('alex@eidara.app'), findsOneWidget);

        // Fix fields and submit
        await tester.enterText(fullNameField, 'Alex Morgan');
        await tester.enterText(passwordField, 'strongpassword');
        await tester.enterText(confirmField, 'strongpassword');

        await tester.ensureVisible(find.text('Create Account'));
        await tester.tap(find.text('Create Account'));
        await tester.pump();

        verify(
          () => authRepository.registerWithEmail(
            fullName: 'Alex Morgan',
            email: 'alex@eidara.app',
            password: 'strongpassword',
          ),
        ).called(1);
        expect(find.byType(AuthErrorBanner), findsOneWidget);
        expect(find.text('Email already in use.'), findsOneWidget);
      },
    );

    testWidgets(
      'triggers side-by-side Google, Apple, back, and Sign In actions',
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

        var backTapped = false;
        var signInTapped = false;

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.light(),
            cubit: cubit,
            onBack: () => backTapped = true,
            onSignIn: () => signInTapped = true,
          ),
        );
        await tester.pump();

        await tester.ensureVisible(find.text('Google'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Google'));
        await tester.pump();
        verify(() => authRepository.signInWithGoogle()).called(1);

        await tester.ensureVisible(find.text('Apple'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Apple'));
        await tester.pump();
        verify(() => authRepository.signInWithApple()).called(1);

        await tester.ensureVisible(find.byType(AppCircularBackButton));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(AppCircularBackButton));
        await tester.pump();
        expect(backTapped, isTrue);

        await tester.ensureVisible(find.text('Sign In'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sign In'));
        await tester.pump();
        expect(signInTapped, isTrue);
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

        expect(find.text('BUAT AKUN.'), findsOneWidget);

        await tester.drag(find.byType(CustomScrollView), const Offset(0, -800));
        await tester.pump();

        expect(find.text('Masuk'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'displays loading indicator and disables submit while authenticating',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final completer = Completer<Result<AuthUser>>();
        when(() => authRepository.signInWithGoogle())
            .thenAnswer((_) => completer.future);

        final cubit = AuthCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        await tester.ensureVisible(find.text('Google'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Google'));
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Loading...'), findsOneWidget);

        final submitButton = tester.widget<FilledButton>(
          find.byType(FilledButton),
        );
        expect(submitButton.onPressed, isNull);

        completer.complete(
          const ErrorResult(AuthenticationFailure(message: 'Cancelled')),
        );
        await tester.pump();
      },
    );
  });
}
