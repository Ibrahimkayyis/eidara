import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/splash_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/screens/splash_screen.dart';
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
    LocaleSettings.setLocaleSync(AppLocale.id);
  });

  Widget buildHarness({required ThemeData theme, required SplashCubit cubit}) {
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
            home: BlocProvider<SplashCubit>.value(
              value: cubit,
              child: const SplashView(),
            ),
          );
        },
      ),
    );
  }

  group('SplashView visual & state fidelity', () {
    testWidgets(
      'renders Light Mode with canvas #FFFFFF, logo SVG, and mute tagline',
      (tester) async {
        final cubit = SplashCubit(
          CheckAuthSession(authRepository),
          minimumDuration: Duration.zero,
        );
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump(const Duration(milliseconds: 600));

        final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
        expect(
          scaffold.backgroundColor ?? AppTheme.light().scaffoldBackgroundColor,
          AppColors.canvas,
        );
        expect(find.byType(SvgPicture), findsOneWidget);

        final taglineFinder = find.text('BECOME WHO YOU CHOOSE TO BE.');
        expect(taglineFinder, findsOneWidget);
        final tagline = tester.widget<Text>(taglineFinder);
        expect(tagline.style?.color, AppColors.mute);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode with canvas #111111, logo SVG, and stone tagline',
      (tester) async {
        final cubit = SplashCubit(
          CheckAuthSession(authRepository),
          minimumDuration: Duration.zero,
        );
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump(const Duration(milliseconds: 600));

        expect(AppTheme.dark().scaffoldBackgroundColor, AppColors.darkCanvas);
        expect(find.byType(SvgPicture), findsOneWidget);

        final taglineFinder = find.text('BECOME WHO YOU CHOOSE TO BE.');
        expect(taglineFinder, findsOneWidget);
        final tagline = tester.widget<Text>(taglineFinder);
        expect(tagline.style?.color, AppColors.stone);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'displays error state + retry CTA and survives 2.0x text scaling',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          tester.platformDispatcher.clearTextScaleFactorTestValue();
        });

        var calls = 0;
        when(() => authRepository.currentUser).thenAnswer((_) {
          calls++;
          throw StateError('session read failed');
        });

        final cubit = SplashCubit(
          CheckAuthSession(authRepository),
          minimumDuration: Duration.zero,
        );
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        unawaited(cubit.initialize());
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));

        expect(find.text('Gagal memuat aplikasi'), findsOneWidget);
        expect(find.text('Coba Lagi'), findsOneWidget);
        expect(calls, 1);

        await tester.tap(find.text('Coba Lagi'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        expect(calls, 2);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
