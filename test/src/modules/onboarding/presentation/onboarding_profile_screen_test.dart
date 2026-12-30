import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/onboarding/presentation/cubit/onboarding_profile_cubit.dart';
import 'package:eidara/src/modules/onboarding/presentation/screens/onboarding_profile_screen.dart';
import 'package:eidara/src/modules/onboarding/presentation/widgets/onboarding_choice_pill.dart';
import 'package:eidara/src/modules/onboarding/presentation/widgets/onboarding_numeric_field.dart';
import 'package:eidara/src/modules/onboarding/presentation/widgets/onboarding_segmented_toggle.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockOnboardingProfileRepository extends Mock
    implements OnboardingProfileRepository;

void main() {
  late _MockOnboardingProfileRepository repository;

  setUpAll(() {
    registerFallbackValue(const OnboardingProfile());
    registerFallbackValue(MeasurementUnit.metric);
  });

  setUp(() {
    repository = _MockOnboardingProfileRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required OnboardingProfileCubit cubit,
    VoidCallback? onCompleted,
    VoidCallback? onSkipped,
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
            home: BlocProvider<OnboardingProfileCubit>.value(
              value: cubit,
              child: OnboardingProfileView(
                onCompleted: onCompleted,
                onSkipped: onSkipped,
              ),
            ),
          );
        },
      ),
    );
  }

  group('OnboardingProfileView (SCR-005) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with empty inputs, no placeholder, and all SCR-005 elements',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(OnboardingTopBar), findsOneWidget);
        expect(find.byType(SvgPicture), findsOneWidget);
        expect(find.text('STEP 1 OF 5 · OPTIONAL'), findsOneWidget);
        expect(find.text('YOUR PROFILE.'), findsOneWidget);
        expect(
          find.text(
            'Optional — helps estimate conservative starting weights. Edit or clear anytime.',
          ),
          findsOneWidget,
        );
        expect(find.text('Units'), findsOneWidget);
        expect(
          find.byType(OnboardingSegmentedToggle<MeasurementUnit>),
          findsOneWidget,
        );
        expect(find.text('Metric (cm / kg)'), findsOneWidget);
        expect(find.text('Imperial (ft / lbs)'), findsOneWidget);
        expect(find.text('Gender (Optional)'), findsOneWidget);
        expect(find.byType(OnboardingChoicePill), findsNWidgets(3));
        expect(find.text('Male'), findsOneWidget);
        expect(find.text('Female'), findsOneWidget);
        expect(find.text('Skip'), findsNWidgets(2));
        expect(find.text('Height (Optional)'), findsOneWidget);
        expect(find.text('Weight (Optional)'), findsOneWidget);
        expect(find.text('cm'), findsOneWidget);
        expect(find.text('kg'), findsOneWidget);
        expect(
          find.text(
            'Stored privately on your device. Used only for weight estimates.',
          ),
          findsOneWidget,
        );
        expect(find.text('Continue'), findsOneWidget);

        // Both numeric fields start empty with NO placeholder
        final textFields = tester
            .widgetList<TextField>(find.byType(TextField))
            .toList();
        expect(textFields, hasLength(2));
        expect(textFields[0].controller?.text, isEmpty);
        expect(textFields[0].decoration?.hintText, isNull);
        expect(textFields[1].controller?.text, isEmpty);
        expect(textFields[1].decoration?.hintText, isNull);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode and switches numeric field fill to canvas on focus',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        InputDecorator heightDecorator() => tester
            .widgetList<InputDecorator>(find.byType(InputDecorator))
            .first;

        expect(AppTheme.dark().scaffoldBackgroundColor, AppColors.darkCanvas);
        expect(heightDecorator().decoration.fillColor, AppColors.darkSurface);

        await tester.tap(find.byType(TextField).first);
        await tester.pump();

        expect(heightDecorator().decoration.fillColor, AppColors.darkCanvas);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'converts displayed height & weight live across Metric <-> Imperial without drift',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        final heightField = find.byType(TextField).at(0);
        final weightField = find.byType(TextField).at(1);

        await tester.enterText(heightField, '175');
        await tester.enterText(weightField, '72');
        await tester.pump();

        await tester.tap(find.text('Imperial (ft / lbs)'));
        await tester.pump();

        expect(find.text('ft'), findsOneWidget);
        expect(find.text('lbs'), findsOneWidget);
        expect(tester.widget<TextField>(heightField).controller?.text, '5.74');
        expect(tester.widget<TextField>(weightField).controller?.text, '158.7');

        await tester.tap(find.text('Metric (cm / kg)'));
        await tester.pump();

        expect(find.text('cm'), findsOneWidget);
        expect(find.text('kg'), findsOneWidget);
        expect(tester.widget<TextField>(heightField).controller?.text, '175');
        expect(tester.widget<TextField>(weightField).controller?.text, '72');
      },
    );

    testWidgets(
      'validates out-of-range measurements, selects Gender, and triggers onCompleted',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.saveProfile(any()))
            .thenAnswer((_) async => const Success(null));

        var completed = false;
        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.light(),
            cubit: cubit,
            onCompleted: () => completed = true,
          ),
        );
        await tester.pump();

        await tester.tap(find.text('Male'));
        await tester.pump();

        await tester.enterText(find.byType(TextField).at(0), '90');
        await tester.enterText(find.byType(TextField).at(1), '350');
        await tester.ensureVisible(find.text('Continue'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        await tester.pump();

        expect(
          find.text('Enter a height between 100 – 250 cm.'),
          findsOneWidget,
        );
        expect(
          find.text('Enter a weight between 30 – 300 kg.'),
          findsOneWidget,
        );
        expect(completed, isFalse);

        // Correct values and submit
        await tester.enterText(find.byType(TextField).at(0), '175');
        await tester.enterText(find.byType(TextField).at(1), '72');
        await tester.ensureVisible(find.text('Continue'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        await tester.pump();

        expect(completed, isTrue);
        verify(
          () => repository.saveProfile(
            const OnboardingProfile(
              gender: ProfileGender.male,
              heightCm: 175,
              weightKg: 72,
            ),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'triggers Skip action in top bar and shows loading state while submitting',
      (tester) async {
        final completer = Completer<Result<void>>();
        when(() => repository.skipProfile(unit: any(named: 'unit')))
            .thenAnswer((_) => completer.future);

        var skipped = false;
        final cubit = OnboardingProfileCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.light(),
            cubit: cubit,
            onSkipped: () => skipped = true,
          ),
        );
        await tester.pump();

        await tester.tap(find.byType(TextButton));
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Loading...'), findsOneWidget);

        completer.complete(const Success(null));
        await tester.pump();

        expect(skipped, isTrue);
      },
    );

    testWidgets('survives 2.0x text scaling in Indonesian with zero overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });

      LocaleSettings.setLocaleSync(AppLocale.id);
      final cubit = OnboardingProfileCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        buildHarness(theme: AppTheme.dark(), cubit: cubit),
      );
      await tester.pump();

      expect(find.text('PROFIL ANDA.'), findsOneWidget);
      expect(find.byType(OnboardingNumericField), findsNWidgets(2));

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
      await tester.pump();

      expect(find.text('Lanjutkan'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
