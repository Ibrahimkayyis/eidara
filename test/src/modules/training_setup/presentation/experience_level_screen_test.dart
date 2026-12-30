import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/experience_level_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/screens/experience_level_screen.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/experience_level_card.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
import 'package:eidara/src/shared/widgets/onboarding_top_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUpAll(() {
    registerFallbackValue(ExperienceLevel.beginner);
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required ExperienceLevelCubit cubit,
    VoidCallback? onBack,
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
            home: BlocProvider<ExperienceLevelCubit>.value(
              value: cubit,
              child: ExperienceLevelView(
                onBack: onBack,
                onCompleted: onCompleted,
                onSkipped: onSkipped,
              ),
            ),
          );
        },
      ),
    );
  }

  group('ExperienceLevelView (SCR-007) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with nothing selected initially and Continue disabled',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ExperienceLevelCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(OnboardingTopBar), findsOneWidget);
        expect(find.byType(AppCircularBackButton), findsOneWidget);
        expect(find.text('Skip'), findsOneWidget);
        expect(find.text('STEP 3 OF 5 · EXPERIENCE LEVEL'), findsOneWidget);
        expect(find.text('YOUR EXPERIENCE.'), findsOneWidget);
        expect(find.byType(ExperienceLevelCard), findsNWidgets(3));
        expect(find.text('Beginner'), findsOneWidget);
        expect(find.text('New or under 6 months'), findsOneWidget);
        expect(find.text('Intermediate'), findsOneWidget);
        expect(find.text('6 to 24 months consistent lifting'), findsOneWidget);
        expect(find.text('Advanced'), findsOneWidget);
        expect(find.text('2+ years structured training'), findsOneWidget);

        final continueButton = tester.widget<FilledButton>(
          find.byType(FilledButton),
        );
        expect(continueButton.onPressed, isNull);
        expect(find.byIcon(Icons.check), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode, selects card with 2px sharp border, enables Continue, and submits',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.saveLevel(ExperienceLevel.beginner))
            .thenAnswer((_) async => const Success(null));

        var completed = false;
        final cubit = ExperienceLevelCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.dark(),
            cubit: cubit,
            onCompleted: () => completed = true,
          ),
        );
        await tester.pump();

        await tester.tap(find.text('Beginner'));
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.check), findsOneWidget);
        final cardContainer = tester.widget<AnimatedContainer>(
          find
              .descendant(
                of: find.byType(ExperienceLevelCard).first,
                matching: find.byType(AnimatedContainer),
              )
              .first,
        );
        final decoration = cardContainer.decoration! as BoxDecoration;
        expect(decoration.borderRadius, BorderRadius.circular(AppRadius.none));
        expect(
          decoration.border,
          Border.all(color: AppColors.onPrimary, width: AppSpacing.xxs),
        );

        await tester.ensureVisible(find.text('Continue'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        await tester.pump();

        expect(completed, isTrue);
        verify(() => repository.saveLevel(ExperienceLevel.beginner)).called(1);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('handles Back, Skip, and loading state while submitting', (
      tester,
    ) async {
      final completer = Completer<Result<void>>();
      when(() => repository.skipSetup()).thenAnswer((_) => completer.future);

      var backTapped = false;
      var skipped = false;
      final cubit = ExperienceLevelCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        buildHarness(
          theme: AppTheme.light(),
          cubit: cubit,
          onBack: () => backTapped = true,
          onSkipped: () => skipped = true,
        ),
      );
      await tester.pump();

      await tester.tap(find.byType(AppCircularBackButton));
      await tester.pump();
      expect(backTapped, isTrue);

      await tester.tap(find.text('Skip'));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading...'), findsOneWidget);

      completer.complete(const Success(null));
      await tester.pump();

      expect(skipped, isTrue);
    });

    testWidgets(
      'survives 2.0x text scaling in Indonesian on 390x844 with zero overflow',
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
        final cubit = ExperienceLevelCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('PENGALAMAN ANDA.'), findsOneWidget);
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
        await tester.pump();

        expect(find.text('Lanjutkan'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
