import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/weekly_schedule_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/screens/weekly_schedule_screen.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/recommended_split_card.dart';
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
    registerFallbackValue(WeeklySchedule.defaultSchedule());
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required WeeklyScheduleCubit cubit,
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
            home: BlocProvider<WeeklyScheduleCubit>.value(
              value: cubit,
              child: WeeklyScheduleView(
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

  group('WeeklyScheduleView (SCR-008) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with all SCR-008 elements and default 3-day schedule',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.bulking));
        when(() => repository.loadLevel())
            .thenAnswer((_) async => const Success(ExperienceLevel.beginner));
        when(() => repository.loadWeeklySchedule())
            .thenAnswer((_) async => const Success(null));

        final cubit = WeeklyScheduleCubit.fromRepository(repository);
        addTearDown(cubit.close);
        await cubit.loadInitialContext();

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(OnboardingTopBar), findsOneWidget);
        expect(find.byType(AppCircularBackButton), findsOneWidget);
        expect(find.text('Skip'), findsOneWidget);
        expect(find.text('STEP 4 OF 5 · WEEKLY TARGET & DAYS'), findsOneWidget);
        expect(find.text('WEEKLY SCHEDULE.'), findsOneWidget);
        expect(find.text('Quick Presets'), findsOneWidget);
        expect(find.text('2 Days'), findsOneWidget);
        expect(find.text('3 Days'), findsOneWidget);
        expect(find.text('5 Days'), findsOneWidget);
        expect(find.text('Custom (1–7 days)'), findsOneWidget);
        expect(find.text('3 / wk'), findsOneWidget);
        expect(find.text('Training Days (3 selected)'), findsOneWidget);
        expect(
          find.text('RECOMMENDED SPLIT · 3-DAY FULL BODY'),
          findsOneWidget,
        );
        expect(
          find.text(
            'Optimal recovery spacing for beginner bulking. Training on another day still counts toward your weekly target.',
          ),
          findsOneWidget,
        );
        expect(find.text('Generate My Plan'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode, switches presets, increments target, toggles day, and submits',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.saveWeeklySchedule(any()))
            .thenAnswer((_) async => const Success(null));

        var completed = false;
        final cubit = WeeklyScheduleCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.dark(),
            cubit: cubit,
            onCompleted: () => completed = true,
          ),
        );
        await tester.pump();

        // Sharp 0px card radius per DESIGN.md
        final splitCardContainer = tester.widget<Container>(
          find
              .descendant(
                of: find.byType(RecommendedSplitCard),
                matching: find.byType(Container),
              )
              .first,
        );
        final splitDecoration = splitCardContainer.decoration! as BoxDecoration;
        expect(
          splitDecoration.borderRadius,
          BorderRadius.circular(AppRadius.none),
        );

        // Preset 5 Days
        await tester.tap(find.text('5 Days'));
        await tester.pumpAndSettle();
        expect(find.text('5 / wk'), findsOneWidget);
        expect(find.text('Training Days (5 selected)'), findsOneWidget);
        expect(
          find.text('RECOMMENDED SPLIT · 5-DAY UPPER / LOWER + PPL'),
          findsOneWidget,
        );

        // Stepper +
        await tester.tap(
          find.bySemanticsLabel('Increase weekly training days'),
        );
        await tester.pumpAndSettle();
        expect(find.text('6 / wk'), findsOneWidget);
        expect(find.text('Training Days (6 selected)'), findsOneWidget);

        // Toggle Sunday to reach 7 selected days
        await tester.tap(find.bySemanticsLabel('Sunday'));
        await tester.pumpAndSettle();
        expect(find.text('7 / wk'), findsOneWidget);
        expect(find.text('Training Days (7 selected)'), findsOneWidget);

        await tester.ensureVisible(find.text('Generate My Plan'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Generate My Plan'));
        await tester.pump();

        expect(completed, isTrue);
        verify(
          () => repository.saveWeeklySchedule(
            const WeeklySchedule(
              weeklyTarget: 7,
              selectedDays: TrainingWeekday.values,
            ),
          ),
        ).called(1);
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
      final cubit = WeeklyScheduleCubit.fromRepository(repository);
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
        final cubit = WeeklyScheduleCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('JADWAL MINGGUAN.'), findsOneWidget);
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
        await tester.pump();

        expect(find.text('Buat Program Saya'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
