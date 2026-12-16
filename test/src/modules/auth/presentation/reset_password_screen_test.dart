import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/screens/reset_password_screen.dart';
import 'package:eidara/src/modules/auth/presentation/widgets/auth_error_banner.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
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
    required ResetPasswordCubit cubit,
    VoidCallback? onBack,
    VoidCallback? onBackToSignIn,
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
            home: BlocProvider<ResetPasswordCubit>.value(
              value: cubit,
              child: ResetPasswordView(
                onBack: onBack,
                onBackToSignIn: onBackToSignIn,
              ),
            ),
          );
        },
      ),
    );
  }

  group('ResetPasswordView (SCR-004) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with all SCR-004 elements and hides confirmation initially',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ResetPasswordCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(AppCircularBackButton), findsOneWidget);
        expect(find.byType(SvgPicture), findsOneWidget);
        expect(find.text('RESET PASSWORD.'), findsOneWidget);
        expect(
          find.text(
            "Enter your account email and we'll send a link to reset your password.",
          ),
          findsOneWidget,
        );
        expect(find.text('Email'), findsOneWidget);
        expect(find.text('Send Reset Link'), findsOneWidget);
        expect(find.text('Back to Sign In'), findsOneWidget);

        // Confirmation block is hidden before sending
        expect(find.text('Reset link sent'), findsNothing);
        expect(find.text("Didn't get it?"), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode and switches email pill fill to canvas when focused',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ResetPasswordCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        InputDecorator decorator() =>
            tester.widget<InputDecorator>(find.byType(InputDecorator));

        expect(AppTheme.dark().scaffoldBackgroundColor, AppColors.darkCanvas);
        expect(decorator().decoration.fillColor, AppColors.darkSurface);

        // Focus email input -> switches fill to canvas (#111111)
        await tester.tap(find.byType(TextFormField));
        await tester.pump();

        expect(decorator().decoration.fillColor, AppColors.darkCanvas);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'validates email, reveals confirmation + 45s countdown, and enables resend at 0',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(
          () => authRepository.sendPasswordResetEmail(email: 'alex@eidara.app'),
        ).thenAnswer((_) async => const Success(null));

        final cubit = ResetPasswordCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        // Invalid email fails validation without clearing input
        await tester.enterText(find.byType(TextFormField), 'invalid-email');
        await tester.tap(find.text('Send Reset Link'));
        await tester.pump();

        expect(
          find.text('Please enter a valid email address.'),
          findsOneWidget,
        );
        expect(find.text('invalid-email'), findsOneWidget);
        expect(find.text('Reset link sent'), findsNothing);

        // Valid email sends reset link and reveals confirmation + 45s countdown
        await tester.enterText(find.byType(TextFormField), 'alex@eidara.app');
        await tester.tap(find.text('Send Reset Link'));
        await tester.pump();

        verify(
          () => authRepository.sendPasswordResetEmail(email: 'alex@eidara.app'),
        ).called(1);
        expect(find.text('Reset link sent'), findsOneWidget);
        expect(
          find.text(
            'If an account matches this email, check your inbox for reset instructions.',
          ),
          findsOneWidget,
        );
        expect(find.text("Didn't get it?"), findsOneWidget);
        expect(find.text('Resend in 45s'), findsOneWidget);

        // Advance 10 seconds -> 35s left
        await tester.pump(const Duration(seconds: 10));
        expect(find.text('Resend in 35s'), findsOneWidget);

        // Advance remaining 35 seconds -> Resend link becomes active
        await tester.pump(const Duration(seconds: 35));
        expect(find.text('Resend link'), findsOneWidget);

        // Tapping Resend link re-sends and resets cooldown to 45s
        await tester.tap(find.text('Resend link'));
        await tester.pump();

        verify(
          () => authRepository.sendPasswordResetEmail(email: 'alex@eidara.app'),
        ).called(1);
        expect(find.text('Resend in 45s'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'displays AuthErrorBanner on failure, clears on edit, and handles navigation callbacks',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(
          () => authRepository.sendPasswordResetEmail(email: 'alex@eidara.app'),
        ).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'Network unavailable.'),
          ),
        );

        var backTapped = false;
        var backToSignInTapped = false;

        final cubit = ResetPasswordCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.light(),
            cubit: cubit,
            onBack: () => backTapped = true,
            onBackToSignIn: () => backToSignInTapped = true,
          ),
        );
        await tester.pump();

        await tester.enterText(find.byType(TextFormField), 'alex@eidara.app');
        await tester.tap(find.text('Send Reset Link'));
        await tester.pump();

        expect(find.byType(AuthErrorBanner), findsOneWidget);
        expect(find.text('Network unavailable.'), findsOneWidget);
        expect(find.text('Reset link sent'), findsNothing);

        // Editing email clears the error banner
        await tester.enterText(find.byType(TextFormField), 'alex2@eidara.app');
        await tester.pump();
        expect(find.byType(AuthErrorBanner), findsNothing);

        // Back button and footer link invoke callbacks
        await tester.tap(find.byType(AppCircularBackButton));
        await tester.pump();
        expect(backTapped, isTrue);

        await tester.tap(find.text('Back to Sign In'));
        await tester.pump();
        expect(backToSignInTapped, isTrue);
      },
    );

    testWidgets(
      'displays loading state and disables submit while sending reset link',
      (tester) async {
        final completer = Completer<Result<void>>();
        when(
          () => authRepository.sendPasswordResetEmail(email: 'alex@eidara.app'),
        ).thenAnswer((_) => completer.future);

        final cubit = ResetPasswordCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        await tester.enterText(find.byType(TextFormField), 'alex@eidara.app');
        await tester.tap(find.text('Send Reset Link'));
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Loading...'), findsOneWidget);

        final button = tester.widget<FilledButton>(find.byType(FilledButton));
        expect(button.onPressed, isNull);

        completer.complete(const Success(null));
        await tester.pump();
      },
    );

    testWidgets(
      'survives 2.0x text scaling in Indonesian with confirmation block visible',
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
        when(
          () => authRepository.sendPasswordResetEmail(email: 'alex@eidara.app'),
        ).thenAnswer((_) async => const Success(null));

        final cubit = ResetPasswordCubit.fromRepository(authRepository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('RESET KATA SANDI.'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField), 'alex@eidara.app');
        await tester.ensureVisible(find.text('Kirim Tautan Reset'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Kirim Tautan Reset'));
        await tester.pump();

        await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
        await tester.pump();

        expect(find.text('Tautan reset terkirim'), findsOneWidget);
        expect(find.text('Kirim ulang dalam 45d'), findsOneWidget);
        expect(find.text('Kembali ke Masuk'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
