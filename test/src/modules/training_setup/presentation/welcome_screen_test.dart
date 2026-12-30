import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/welcome_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/screens/welcome_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUp(() {
    repository = _MockTrainingSetupRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required WelcomeCubit cubit,
    VoidCallback? onGoToDashboard,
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
            home: BlocProvider<WelcomeCubit>.value(
              value: cubit,
              child: WelcomeView(onGoToDashboard: onGoToDashboard),
            ),
          );
        },
      ),
    );
  }

  group('WelcomeView (SCR-009b)', () {
    testWidgets(
      'renders Light Mode with logo, headline, sharp 0px summary card, and CTA',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.bulking));
        when(() => repository.loadCustomProgram())
            .thenAnswer((_) async => const Success(null));
        when(() => repository.loadWeeklySchedule())
            .thenAnswer((_) async => const Success(null));

        var wentToDashboard = false;
        final cubit = WelcomeCubit.fromRepository(repository);
        addTearDown(cubit.close);
        await cubit.loadSummary();

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.light(),
            cubit: cubit,
            onGoToDashboard: () => wentToDashboard = true,
          ),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(SvgPicture), findsOneWidget);
        expect(find.text('WELCOME\nTO EIDARA.'), findsOneWidget);
        expect(
          find.text(
            'Become who you choose to be. Your training plan, offline logging, and weekly streak are ready.',
          ),
          findsOneWidget,
        );
        expect(find.text('GOAL'), findsOneWidget);
        expect(find.text('Bulking'), findsOneWidget);
        expect(find.text('TARGET'), findsOneWidget);
        expect(find.text('3× / week'), findsOneWidget);
        expect(
          find.text('You can change your goal, schedule, or units anytime.'),
          findsOneWidget,
        );
        expect(find.text('Go to Dashboard'), findsOneWidget);

        final summaryCard = tester.widget<Container>(
          find
              .ancestor(of: find.text('GOAL'), matching: find.byType(Container))
              .first,
        );
        final decoration = summaryCard.decoration! as BoxDecoration;
        expect(decoration.color, AppColors.softCloud);
        expect(decoration.borderRadius, BorderRadius.circular(AppRadius.none));

        await tester.tap(find.text('Go to Dashboard'));
        expect(wentToDashboard, isTrue);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode with custom goal and flexible fallback when null',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.custom));
        when(() => repository.loadCustomProgram())
            .thenAnswer((_) async => const Success(null));
        when(() => repository.loadWeeklySchedule()).thenAnswer(
          (_) async => const Success(
            WeeklySchedule(
              weeklyTarget: 5,
              selectedDays: [
                TrainingWeekday.monday,
                TrainingWeekday.tuesday,
                TrainingWeekday.wednesday,
                TrainingWeekday.friday,
                TrainingWeekday.saturday,
              ],
            ),
          ),
        );

        final customCubit = WelcomeCubit.fromRepository(repository);
        addTearDown(customCubit.close);
        await customCubit.loadSummary();

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: customCubit),
        );
        await tester.pump();

        expect(AppTheme.dark().scaffoldBackgroundColor, AppColors.darkCanvas);
        expect(find.text('Build My Own'), findsOneWidget);
        expect(find.text('5× / week'), findsOneWidget);

        final summaryCard = tester.widget<Container>(
          find
              .ancestor(of: find.text('GOAL'), matching: find.byType(Container))
              .first,
        );
        final decoration = summaryCard.decoration! as BoxDecoration;
        expect(decoration.color, AppColors.darkSurface);
        expect(decoration.borderRadius, BorderRadius.circular(AppRadius.none));
        expect(tester.takeException(), isNull);

        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(null));
        when(() => repository.loadWeeklySchedule())
            .thenAnswer((_) async => const Success(null));

        final flexibleCubit = WelcomeCubit.fromRepository(repository);
        addTearDown(flexibleCubit.close);
        await flexibleCubit.loadSummary();

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: flexibleCubit),
        );
        await tester.pump();

        expect(find.text('Flexible'), findsOneWidget);
        expect(find.text('3× / week'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'survives 2.0x Indonesian text scaling on 390x844 with zero overflow',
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
        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.bulking));
        when(() => repository.loadCustomProgram())
            .thenAnswer((_) async => const Success(null));
        when(() => repository.loadWeeklySchedule())
            .thenAnswer((_) async => const Success(null));

        final cubit = WelcomeCubit.fromRepository(repository);
        addTearDown(cubit.close);
        await cubit.loadSummary();

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('SELAMAT DATANG\nDI EIDARA.'), findsOneWidget);
        expect(find.text('TUJUAN'), findsOneWidget);
        expect(find.text('TARGET'), findsOneWidget);
        expect(find.text('3× / minggu'), findsOneWidget);
        expect(find.text('Buka Dasbor'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
