import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/exercise_catalog_picker_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/screens/exercise_catalog_picker_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUp(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget buildHarness({
    required ThemeData theme,
    required ExerciseCatalogPickerCubit cubit,
    VoidCallback? onClose,
    ValueChanged<List<ProgramExercisePreview>>? onConfirm,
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
            home: BlocProvider<ExerciseCatalogPickerCubit>.value(
              value: cubit,
              child: ExerciseCatalogPickerView(
                sessionTabLabel: 'Mon · A',
                onClose: onClose,
                onConfirm: onConfirm,
              ),
            ),
          );
        },
      ),
    );
  }

  group('ExerciseCatalogPickerView (SCR-013b) visual & behavioral fidelity', () {
    testWidgets(
      'renders Light Mode with header, search, categories, filters, and In Session badge',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog())
          ..initialize(existingExerciseIds: const ['flat_barbell_bench_press']);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.light(), cubit: cubit),
        );
        await tester.pump();

        expect(AppTheme.light().scaffoldBackgroundColor, AppColors.canvas);
        expect(find.text('ADD EXERCISE'), findsOneWidget);
        expect(find.text('Reset'), findsOneWidget);
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Chest'), findsOneWidget);
        expect(find.text('Back'), findsOneWidget);
        expect(find.text('Legs'), findsOneWidget);
        expect(find.text('Shoulders'), findsOneWidget);
        expect(find.text('Equipment: All'), findsOneWidget);
        expect(find.text('Level: All'), findsOneWidget);
        expect(find.text('Type: All'), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('In Session'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('In Session'), findsOneWidget);
        expect(find.text('Select Exercises to Add'), findsOneWidget);
        expect(
          find.text('Offline catalog · Tap Guide ↗ for MuscleWiki form demo'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders Dark Mode, filters Chest, selects 2 exercises, and confirms',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        List<ProgramExercisePreview>? confirmed;
        final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog())
          ..initialize(existingExerciseIds: const ['flat_barbell_bench_press']);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(
            theme: AppTheme.dark(),
            cubit: cubit,
            onConfirm: (selected) => confirmed = selected,
          ),
        );
        await tester.pump();

        await tester.tap(find.text('Chest'));
        await tester.pumpAndSettle();

        expect(find.text('CHEST · 5 EXERCISES · OFFLINE'), findsOneWidget);
        expect(find.text('Incline Dumbbell Press'), findsOneWidget);
        expect(find.text('Cable Chest Fly'), findsOneWidget);

        await tester.tap(find.text('Incline Dumbbell Press'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Cable Chest Fly'));
        await tester.pumpAndSettle();

        expect(find.text('2 selected'), findsOneWidget);
        expect(find.text('Add 2 Exercises to Mon · A'), findsOneWidget);

        await tester.tap(find.text('Add 2 Exercises to Mon · A'));
        await tester.pump();

        expect(confirmed?.length, 2);
        expect(confirmed?.map((e) => e.exerciseId).toList(), const [
          'incline_dumbbell_press',
          'cable_chest_fly',
        ]);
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
        final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog())
          ..initialize(existingExerciseIds: const ['flat_barbell_bench_press']);
        addTearDown(cubit.close);

        await tester.pumpWidget(
          buildHarness(theme: AppTheme.dark(), cubit: cubit),
        );
        await tester.pump();

        expect(find.text('TAMBAH GERAKAN'), findsOneWidget);
        expect(find.text('Pilih Gerakan untuk Ditambahkan'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
