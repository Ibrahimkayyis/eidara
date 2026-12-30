import 'dart:async';

import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/screens/program_preview_screen.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_session_row.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/session_preview_bottom_sheet.dart';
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

  setUp(() {
    repository = _MockTrainingSetupRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required ProgramPreviewCubit cubit,
    VoidCallback? onBack,
    VoidCallback? onStarted,
    VoidCallback? onCustomize,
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
            home: BlocProvider<ProgramPreviewCubit>.value(
              value: cubit,
              child: ProgramPreviewView(
                onBack: onBack,
                onStarted: onStarted,
                onCustomize: onCustomize,
                onSkipped: onSkipped,
              ),
            ),
          );
        },
      ),
    );
  }

  group('ProgramPreviewView (SCR-009) & Session Bottom Sheet', () {
    testWidgets(
      'renders Light Mode with all SCR-009 elements and 3 session rows',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ProgramPreviewCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(OnboardingTopBar), findsOneWidget);
        expect(find.byType(AppCircularBackButton), findsOneWidget);
        expect(find.text('Skip'), findsOneWidget);
        expect(find.text('STEP 5 OF 5 · RECOMMENDED PROGRAM'), findsOneWidget);
        expect(find.text('FULL BODY\nFOUNDATION.'), findsOneWidget);
        expect(find.text('Bulking'), findsOneWidget);
        expect(find.text('Beginner'), findsOneWidget);
        expect(find.text('3 Days / Wk'), findsOneWidget);
        expect(find.byType(ProgramSessionRow), findsNWidgets(3));
        expect(find.text('MON · SESSION A'), findsOneWidget);
        expect(find.text('WED · SESSION B'), findsOneWidget);
        expect(find.text('FRI · SESSION C'), findsOneWidget);
        expect(find.text('Full Body — Squat & Push Focus'), findsOneWidget);
        expect(find.text('Full Body — Hinge & Overhead Focus'), findsOneWidget);
        expect(find.text('Full Body — Legs & Incline Focus'), findsOneWidget);
        expect(
          find.text(
            'General training guide only — not medical advice. Start light and prioritize proper technique.',
          ),
          findsOneWidget,
        );
        expect(find.text('Start This Program'), findsOneWidget);
        expect(find.text('Customize This Plan'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'opens Dark Mode bottom sheet on session row tap and triggers customize',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(
          () => repository.completeSetup(
            programTemplateId: 'bulking_beginner_3d',
            customizeRequested: true,
          ),
        ).thenAnswer((_) async => const Success(null));

        var customized = false;
        final cubit = ProgramPreviewCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.dark(),
            cubit: cubit,
            onCustomize: () => customized = true,
          ),
        );
        await tester.pump();

        // Tap Session A row -> opens bottom sheet
        await tester.tap(find.text('Full Body — Squat & Push Focus'));
        await tester.pumpAndSettle();

        expect(find.byType(SessionPreviewBottomSheet), findsOneWidget);
        expect(find.text('5 Exercises'), findsOneWidget);
        expect(find.text('15 Total Sets'), findsOneWidget);
        expect(find.text('~50 min'), findsOneWidget);
        expect(find.text('01'), findsOneWidget);
        expect(find.text('Barbell Back Squat'), findsOneWidget);
        expect(find.text('Flat Barbell Bench Press'), findsOneWidget);

        final sheetScrollable = find.descendant(
          of: find.byType(SessionPreviewBottomSheet),
          matching: find.byType(Scrollable),
        );
        await tester.scrollUntilVisible(
          find.text('Plank Hold'),
          200,
          scrollable: sheetScrollable,
        );
        await tester.pumpAndSettle();
        expect(find.text('05'), findsOneWidget);
        expect(find.text('Plank Hold'), findsOneWidget);
        expect(find.text('Guide'), findsWidgets);

        // Tap Customize This Session inside sheet
        await tester.tap(find.text('Customize This Session'));
        await tester.pumpAndSettle();

        expect(customized, isTrue);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('handles Back, Skip, Start, and loading state', (tester) async {
      final completer = Completer<Result<void>>();
      when(() => repository.skipSetup()).thenAnswer((_) => completer.future);
      when(
        () => repository.completeSetup(
          programTemplateId: 'bulking_beginner_3d',
          customizeRequested: false,
        ),
      ).thenAnswer((_) async => const Success(null));

      var backTapped = false;
      var started = false;
      var skipped = false;
      final cubit = ProgramPreviewCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        buildHarness(
          theme: AppTheme.light(),
          cubit: cubit,
          onBack: () => backTapped = true,
          onStarted: () => started = true,
          onSkipped: () => skipped = true,
        ),
      );
      await tester.pump();

      await tester.tap(find.byType(AppCircularBackButton));
      await tester.pump();
      expect(backTapped, isTrue);

      await tester.ensureVisible(find.text('Start This Program'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start This Program'));
      await tester.pump();
      expect(started, isTrue);

      await tester.ensureVisible(find.text('Skip'));
      await tester.pumpAndSettle();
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
        final cubit = ProgramPreviewCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('FONDASI\nFULL BODY.'), findsOneWidget);
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
        await tester.pump();

        expect(find.text('Mulai Program Ini'), findsOneWidget);
        expect(find.text('Sesuaikan Program Ini'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
