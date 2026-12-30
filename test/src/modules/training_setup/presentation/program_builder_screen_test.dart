import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_builder_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/screens/program_builder_screen.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/exercise_metric_editor_sheet.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_builder_exercise_card.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_builder_options_sheet.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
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
    registerFallbackValue(
      const CustomProgramDraft(id: 'fallback', name: 'Fallback', sessions: []),
    );
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required ProgramBuilderCubit cubit,
    VoidCallback? onBack,
    VoidCallback? onSaved,
    Future<List<ProgramExercisePreview>?> Function(String, List<String>)?
    onOpenCatalogPicker,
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
            home: BlocProvider<ProgramBuilderCubit>.value(
              value: cubit,
              child: ProgramBuilderView(
                onBack: onBack,
                onSaved: onSaved,
                onOpenCatalogPicker: onOpenCatalogPicker,
              ),
            ),
          );
        },
      ),
    );
  }

  group('ProgramBuilderView (SCR-013) & Options Sheet', () {
    testWidgets(
      'renders Light Mode with all SCR-013 elements and sharp 0px exercise cards',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ProgramBuilderCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.byType(AppCircularBackButton), findsOneWidget);
        expect(find.text('PROGRAM BUILDER'), findsOneWidget);
        expect(find.text('PROGRAM NAME'), findsOneWidget);
        expect(find.text('Full Body Foundation (Copy)'), findsOneWidget);
        expect(find.text('Mon · A'), findsOneWidget);
        expect(find.text('Wed · B'), findsOneWidget);
        expect(find.text('Fri · C'), findsOneWidget);
        expect(find.text('+ Day'), findsOneWidget);
        expect(find.text('Full Body — Squat & Push Focus'), findsOneWidget);
        expect(find.text('Barbell Back Squat'), findsOneWidget);
        expect(find.text('EST.'), findsNWidgets(2));
        expect(find.text('40 kg'), findsOneWidget);
        expect(find.text('Save & Activate Program'), findsOneWidget);
        expect(
          find.text(
            'Est. loads are calibrated from your profile · Editable anytime',
          ),
          findsOneWidget,
        );

        final firstCard = tester.widget<Container>(
          find
              .descendant(
                of: find.byType(ProgramBuilderExerciseCard).first,
                matching: find.byType(Container),
              )
              .first,
        );
        final cardDecoration = firstCard.decoration! as BoxDecoration;
        expect(
          cardDecoration.borderRadius,
          BorderRadius.circular(AppRadius.none),
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'opens Dark Mode options sheet on More button and duplicates session',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ProgramBuilderCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        await tester.tap(find.bySemanticsLabel('More program options'));
        await tester.pumpAndSettle();

        expect(find.byType(ProgramBuilderOptionsSheet), findsOneWidget);
        expect(find.text('SESSION & PROGRAM OPTIONS'), findsOneWidget);
        expect(find.text('Rename Session'), findsOneWidget);
        expect(find.text('Duplicate Session'), findsOneWidget);
        expect(find.text('Recalculate Est. Loads'), findsOneWidget);
        expect(find.text('Reset to Template Defaults'), findsOneWidget);
        expect(find.text('Delete Session (Mon · A)'), findsOneWidget);
        expect(find.text('Discard Changes'), findsOneWidget);
        expect(find.text('Cancel'), findsOneWidget);

        await tester.tap(find.text('Duplicate Session'));
        await tester.pumpAndSettle();

        expect(cubit.state.draft.sessions.length, 4);
        expect(cubit.activeSession.sessionLetter, 'D');
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'opens catalog picker callback, adds returned exercises, and saves',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        when(() => repository.saveCustomProgram(any()))
            .thenAnswer((_) async => const Success(null));

        var saved = false;
        String? receivedTabLabel;
        final cubit = ProgramBuilderCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.dark(),
            cubit: cubit,
            onSaved: () => saved = true,
            onOpenCatalogPicker: (tabLabel, existingIds) async {
              receivedTabLabel = tabLabel;
              return const [
                ProgramExercisePreview(
                  exerciseId: 'cable_chest_fly',
                  name: 'Cable Chest Fly',
                  sets: 3,
                  repRange: '12–15',
                  restSeconds: 60,
                  muscleGroup: ExerciseMuscleGroup.chest,
                  equipment: ExerciseEquipment.cable,
                  isCompound: false,
                ),
              ];
            },
          ),
        );
        await tester.pump();

        // Scroll down and open catalog picker
        await tester.scrollUntilVisible(
          find.text('+ Add Exercise from Catalog'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('+ Add Exercise from Catalog'));
        await tester.pumpAndSettle();

        expect(receivedTabLabel, 'Mon · A');
        expect(cubit.activeSession.exercises.length, 6);

        await tester.tap(find.text('Save & Activate Program'));
        await tester.pump();

        expect(saved, isTrue);
        verify(() => repository.saveCustomProgram(any())).called(1);
        expect(tester.takeException(), isNull);
      },
    );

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
        final cubit = ProgramBuilderCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('PEMBUAT PROGRAM'), findsOneWidget);
        expect(find.text('Simpan & Aktifkan Program'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Edit Exercise & Rename Session Bottom Sheets', () {
    const sampleExercise = EditableProgramExercise(
      uid: 'uid-1',
      exerciseId: 'incline_db_press',
      name: 'Incline DB Press',
      muscleGroup: ExerciseMuscleGroup.chest,
      equipment: ExerciseEquipment.dumbbell,
      isCompound: true,
      sets: 3,
      repRange: '8–10',
      loadKg: 14,
      isEstimatedLoad: true,
      restSeconds: 90,
    );

    Widget buildSheetHost({required ThemeData theme, required Widget child}) {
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
              home: Scaffold(body: Center(child: child)),
            );
          },
        ),
      );
    }

    testWidgets(
      'ExerciseMetricEditorSheet renders symmetric Cancel/Apply buttons on 360x800 Light Mode',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        ExerciseMetricEditResult? result;
        await tester.pumpWidget(
          buildSheetHost(
            theme: AppTheme.light(),
            child: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result = await showExerciseMetricEditorSheet(
                    context: context,
                    exercise: sampleExercise,
                  );
                },
                child: const Text('Open Edit'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Edit'));
        await tester.pumpAndSettle();

        final cancelRect = tester.getRect(find.byType(OutlinedButton));
        final applyRect = tester.getRect(find.byType(FilledButton));

        expect(cancelRect.height, AppSpacing.section);
        expect(applyRect.height, AppSpacing.section);
        expect(cancelRect.top, applyRect.top);
        expect(cancelRect.bottom, applyRect.bottom);
        expect(cancelRect.width, closeTo(applyRect.width, 0.5));
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Apply Changes'));
        await tester.pumpAndSettle();

        expect(result, isNotNull);
        expect(result!.sets, 3);
        expect(result!.repRange, '8–10');
        expect(result!.loadKg, 14);
        expect(result!.restSeconds, 90);
      },
    );

    testWidgets(
      'RenameSessionSheet renders symmetric Cancel/Apply buttons on 360x800 Dark Mode',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        RenameSessionResult? result;
        await tester.pumpWidget(
          buildSheetHost(
            theme: AppTheme.dark(),
            child: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result = await showRenameSessionSheet(
                    context: context,
                    initialTitle: 'Full Body — Legs & Incline Focus',
                    initialWeekday: TrainingWeekday.friday,
                  );
                },
                child: const Text('Open Rename'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Rename'));
        await tester.pumpAndSettle();

        final cancelRect = tester.getRect(find.byType(OutlinedButton));
        final applyRect = tester.getRect(find.byType(FilledButton));

        expect(cancelRect.height, AppSpacing.section);
        expect(applyRect.height, AppSpacing.section);
        expect(cancelRect.top, applyRect.top);
        expect(cancelRect.bottom, applyRect.bottom);
        expect(cancelRect.width, closeTo(applyRect.width, 0.5));
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Apply Changes'));
        await tester.pumpAndSettle();

        expect(result, isNotNull);
        expect(result!.title, 'Full Body — Legs & Incline Focus');
        expect(result!.weekday, TrainingWeekday.friday);
      },
    );

    testWidgets(
      'both sheets stack actions cleanly under 2.0x Indonesian text scale on 390x844',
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
        await tester.pumpWidget(
          buildSheetHost(
            theme: AppTheme.dark(),
            child: Builder(
              builder: (context) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: () => showExerciseMetricEditorSheet(
                      context: context,
                      exercise: sampleExercise,
                    ),
                    child: const Text('Open Edit'),
                  ),
                  ElevatedButton(
                    onPressed: () => showRenameSessionSheet(
                      context: context,
                      initialTitle: 'Full Body — Legs & Incline Focus',
                      initialWeekday: TrainingWeekday.friday,
                    ),
                    child: const Text('Open Rename'),
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Edit'));
        await tester.pumpAndSettle();
        expect(find.text('UBAH GERAKAN'), findsOneWidget);
        expect(find.text('Terapkan Perubahan'), findsOneWidget);
        expect(find.text('Batal'), findsOneWidget);
        expect(
          tester.getRect(find.byType(FilledButton)).bottom,
          lessThanOrEqualTo(tester.getRect(find.byType(OutlinedButton)).top),
        );
        expect(tester.takeException(), isNull);

        await tester.ensureVisible(find.text('Batal'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Batal'));
        await tester.pumpAndSettle();
        expect(find.text('UBAH GERAKAN'), findsNothing);

        await tester.tap(find.text('Open Rename'));
        await tester.pumpAndSettle();
        expect(find.text('Ubah Nama Sesi'), findsOneWidget);
        expect(find.text('Terapkan Perubahan'), findsOneWidget);
        expect(find.text('Batal'), findsOneWidget);
        expect(
          tester.getRect(find.byType(FilledButton)).bottom,
          lessThanOrEqualTo(tester.getRect(find.byType(OutlinedButton)).top),
        );
        expect(tester.takeException(), isNull);
      },
    );
  });
}
