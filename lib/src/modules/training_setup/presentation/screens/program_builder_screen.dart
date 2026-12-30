import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_builder_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_builder_state.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/exercise_metric_editor_sheet.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_builder_exercise_card.dart';
import 'package:eidara/src/modules/training_setup/presentation/widgets/program_builder_options_sheet.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Custom program builder screen (`SCR-013`, `F6`, `F7`, `UF-06`).
///
/// Matches `SCR-013 · Program Builder (Light)` and
/// `SCR-013 · Program Builder (Dark)` using design tokens from `DESIGN.md`.
@RoutePage()
class ProgramBuilderScreen extends StatelessWidget {
  const ProgramBuilderScreen({super.key, this.initialSessionIndex = 0});

  final int initialSessionIndex;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocProvider(
      create: (context) {
        final cubit = ProgramBuilderCubit.fromRepository(
          context.read<TrainingSetupRepository>(),
        );
        unawaited(
          cubit.loadInitialProgram(
            titleBuilder: (key) => _localizedCopyTitle(t, key),
            initialSessionIndex: initialSessionIndex,
          ),
        );
        return cubit;
      },
      child: const ProgramBuilderView(),
    );
  }
}

String _localizedCopyTitle(Translations t, ProgramTitleKey key) {
  final base = switch (key) {
    ProgramTitleKey.fullBodyFoundation =>
      t.onboarding.builder.titlesInline.fullBodyFoundation,
    ProgramTitleKey.fullBodyEssentials =>
      t.onboarding.builder.titlesInline.fullBodyEssentials,
    ProgramTitleKey.fullBodyConditioning =>
      t.onboarding.builder.titlesInline.fullBodyConditioning,
    ProgramTitleKey.upperLowerStrength =>
      t.onboarding.builder.titlesInline.upperLowerStrength,
    ProgramTitleKey.upperLowerCut =>
      t.onboarding.builder.titlesInline.upperLowerCut,
    ProgramTitleKey.hybridPplSplit =>
      t.onboarding.builder.titlesInline.hybridPplSplit,
    ProgramTitleKey.pushPullLegs =>
      t.onboarding.builder.titlesInline.pushPullLegs,
    ProgramTitleKey.pplActiveRecovery =>
      t.onboarding.builder.titlesInline.pplActiveRecovery,
  };
  return t.onboarding.builder.copyNameTemplate(title: base);
}

class ProgramBuilderView extends StatefulWidget {
  const ProgramBuilderView({
    super.key,
    this.onBack,
    this.onSaved,
    this.onOpenCatalogPicker,
  });

  /// Optional navigation overrides for widget tests.
  final VoidCallback? onBack;
  final VoidCallback? onSaved;
  final Future<List<ProgramExercisePreview>?> Function(
    String sessionTabLabel,
    List<String> existingExerciseIds,
  )?
  onOpenCatalogPicker;

  @override
  State<ProgramBuilderView> createState() => _ProgramBuilderViewState();
}

class _ProgramBuilderViewState extends State<ProgramBuilderView> {
  static const double _menuTouchTarget = 44;
  static const double _menuCircleSize = 36;
  static const double _tabMinHeight = 36;

  late final TextEditingController _nameController;
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  void _handleBack(BuildContext context) {
    if (widget.onBack != null) {
      widget.onBack!();
      return;
    }
    final router = context.router;
    if (router.canPop()) {
      unawaited(router.maybePop());
    } else {
      unawaited(router.replace(const ProgramPreviewRoute()));
    }
  }

  void _handleSaved(BuildContext context) {
    if (widget.onSaved != null) {
      widget.onSaved!();
      return;
    }
    unawaited(context.router.replaceAll([const WelcomeRoute()]));
  }

  String _dayShortTitle(Translations t, TrainingWeekday day) {
    return switch (day) {
      TrainingWeekday.monday => t.onboarding.builder.dayShortTitle.mon,
      TrainingWeekday.tuesday => t.onboarding.builder.dayShortTitle.tue,
      TrainingWeekday.wednesday => t.onboarding.builder.dayShortTitle.wed,
      TrainingWeekday.thursday => t.onboarding.builder.dayShortTitle.thu,
      TrainingWeekday.friday => t.onboarding.builder.dayShortTitle.fri,
      TrainingWeekday.saturday => t.onboarding.builder.dayShortTitle.sat,
      TrainingWeekday.sunday => t.onboarding.builder.dayShortTitle.sun,
    };
  }

  String _sessionFocusTitle(Translations t, SessionFocusKey key) {
    return switch (key) {
      SessionFocusKey.fullBodySquatPush =>
        t.onboarding.preview.sessionFocus.fullBodySquatPush,
      SessionFocusKey.fullBodyHingeOverhead =>
        t.onboarding.preview.sessionFocus.fullBodyHingeOverhead,
      SessionFocusKey.fullBodyLegsIncline =>
        t.onboarding.preview.sessionFocus.fullBodyLegsIncline,
      SessionFocusKey.upperStrength =>
        t.onboarding.preview.sessionFocus.upperStrength,
      SessionFocusKey.lowerStrength =>
        t.onboarding.preview.sessionFocus.lowerStrength,
      SessionFocusKey.upperHypertrophy =>
        t.onboarding.preview.sessionFocus.upperHypertrophy,
      SessionFocusKey.lowerHypertrophy =>
        t.onboarding.preview.sessionFocus.lowerHypertrophy,
      SessionFocusKey.pushFocus => t.onboarding.preview.sessionFocus.pushFocus,
      SessionFocusKey.pullFocus => t.onboarding.preview.sessionFocus.pullFocus,
      SessionFocusKey.legsFocus => t.onboarding.preview.sessionFocus.legsFocus,
      SessionFocusKey.activeRecovery =>
        t.onboarding.preview.sessionFocus.activeRecovery,
    };
  }

  String _localizedError(Translations t, String errorCode) {
    return switch (errorCode) {
      'empty_program_name' => t.onboarding.builder.validationNameEmpty,
      'empty_session' => t.onboarding.builder.validationEmptySession,
      _ => errorCode,
    };
  }

  Future<void> _openMetricEditor(
    BuildContext context, {
    required int exerciseIndex,
    required EditableProgramExercise exercise,
  }) async {
    final cubit = context.read<ProgramBuilderCubit>();
    final result = await showExerciseMetricEditorSheet(
      context: context,
      exercise: exercise,
    );
    if (result == null || !mounted) return;
    cubit.updateExercise(
      exerciseIndex,
      sets: result.sets,
      repRange: result.repRange,
      loadKg: result.loadKg,
      restSeconds: result.restSeconds,
    );
  }

  Future<void> _openOptionsSheet(
    BuildContext context, {
    required EditableProgramSession session,
    required String dayTabLabel,
    required String sessionTitle,
    required bool canDuplicate,
    required bool canDelete,
  }) async {
    final t = Translations.of(context);
    final cubit = context.read<ProgramBuilderCubit>();
    final action = await showProgramBuilderOptionsSheet(
      context: context,
      dayTabLabel: dayTabLabel,
      sessionTitle: sessionTitle,
      canDuplicate: canDuplicate,
      canDelete: canDelete,
    );
    if (action == null || !context.mounted) return;

    switch (action) {
      case ProgramBuilderOptionAction.renameSession:
        final renamed = await showRenameSessionSheet(
          context: context,
          initialTitle: sessionTitle,
          initialWeekday: session.weekday,
        );
        if (renamed != null && context.mounted) {
          cubit.renameActiveSession(
            title: renamed.title,
            weekday: renamed.weekday,
          );
        }
      case ProgramBuilderOptionAction.duplicateSession:
        cubit.duplicateActiveSession();
      case ProgramBuilderOptionAction.recalculateLoads:
        cubit.recalculateEstimatedLoads();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(t.onboarding.builder.recalculateLoadsDone)),
          );
      case ProgramBuilderOptionAction.resetDefaults:
        cubit.resetToRecommended(
          titleBuilder: (key) => _localizedCopyTitle(t, key),
        );
      case ProgramBuilderOptionAction.deleteSession:
        cubit.removeCurrentSession();
      case ProgramBuilderOptionAction.discardChanges:
        _handleBack(context);
    }
  }

  Future<void> _openCatalogPicker(
    BuildContext context, {
    required String dayTabLabel,
    required List<String> existingExerciseIds,
  }) async {
    final cubit = context.read<ProgramBuilderCubit>();
    final selected = widget.onOpenCatalogPicker != null
        ? await widget.onOpenCatalogPicker!(dayTabLabel, existingExerciseIds)
        : await context.router.push<List<ProgramExercisePreview>>(
            ExerciseCatalogPickerRoute(
              sessionTabLabel: dayTabLabel,
              existingExerciseIds: existingExerciseIds,
            ),
          );
    if (selected == null || selected.isEmpty || !mounted) return;
    cubit.addExercisesFromCatalog(selected);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final surfacePill = isDark ? AppColors.darkSurface : AppColors.softCloud;
    final dividerColor = isDark
        ? AppColors.darkHairline
        : AppColors.hairlineSoft;
    final isLargeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: theme.scaffoldBackgroundColor,
      systemNavigationBarIconBrightness: isDark
          ? Brightness.light
          : Brightness.dark,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: BlocConsumer<ProgramBuilderCubit, ProgramBuilderState>(
        listenWhen: (previous, current) =>
            previous.isSaved != current.isSaved ||
            previous.draft.name != current.draft.name,
        listener: (context, state) {
          if (_nameController.text != state.draft.name) {
            _nameController.value = _nameController.value.copyWith(
              text: state.draft.name,
              selection: TextSelection.collapsed(
                offset: state.draft.name.length,
              ),
            );
          }
          if (state.isSaved) {
            context.read<ProgramBuilderCubit>().resetNavigationFlags();
            _handleSaved(context);
          }
        },
        builder: (context, state) {
          final cubit = context.read<ProgramBuilderCubit>();
          final draft = state.draft;
          final sessionIndex = state.selectedSessionIndex.clamp(
            0,
            draft.sessions.length - 1,
          );
          final session = draft.sessions[sessionIndex];
          final activeDayTabLabel = t.onboarding.builder.dayTabLabel(
            day: _dayShortTitle(t, session.weekday),
            letter: session.sessionLetter,
          );
          final activeSessionTitle =
              session.customTitle ?? _sessionFocusTitle(t, session.focusKey);
          final isSubmitting = state.isSubmitting;
          final canAddDay = draft.sessions.length < WeeklySchedule.maxDays;
          final canDeleteDay = draft.sessions.length > WeeklySchedule.minDays;

          if (!state.isEditingName && _nameController.text != draft.name) {
            _nameController.text = draft.name;
          }

          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  // Top header: back + PROGRAM BUILDER + menu
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.xl.w,
                      AppSpacing.sm.h,
                      AppSpacing.xl.w,
                      AppSpacing.xs.h,
                    ),
                    child: Row(
                      children: [
                        AppCircularBackButton(
                          tooltip: t.common.back,
                          onPressed: isSubmitting
                              ? null
                              : () => _handleBack(context),
                        ),
                        Expanded(
                          child: Text(
                            t.onboarding.builder.screenTitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.buttonSm.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        Semantics(
                          button: true,
                          enabled: !isSubmitting,
                          label: t.onboarding.builder.moreOptionsSemantics,
                          child: ExcludeSemantics(
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: isSubmitting
                                  ? null
                                  : () => unawaited(
                                      _openOptionsSheet(
                                        context,
                                        session: session,
                                        dayTabLabel: activeDayTabLabel,
                                        sessionTitle: activeSessionTitle,
                                        canDuplicate: canAddDay,
                                        canDelete: canDeleteDay,
                                      ),
                                    ),
                              child: SizedBox(
                                width: _menuTouchTarget,
                                height: _menuTouchTarget,
                                child: Center(
                                  child: Container(
                                    width: _menuCircleSize,
                                    height: _menuCircleSize,
                                    decoration: BoxDecoration(
                                      color: surfacePill,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.more_horiz,
                                      size: AppSpacing.lg,
                                      color: colors.onSurface,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Scrollable builder body
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            AppSpacing.xl.w,
                            AppSpacing.md.h,
                            AppSpacing.xl.w,
                            AppSpacing.xl.h,
                          ),
                          sliver: SliverList.list(
                            children: [
                              // Program name header
                              if (isLargeText) ...[
                                Text(
                                  t.onboarding.builder.programNameLabel,
                                  style: AppTextStyles.captionSm.copyWith(
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.6,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  t.onboarding.builder.customCopyMeta(
                                    count: draft.sessions.length,
                                  ),
                                  style: AppTextStyles.captionSm.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ] else
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        t.onboarding.builder.programNameLabel,
                                        style: AppTextStyles.captionSm.copyWith(
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.6,
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Text(
                                      t.onboarding.builder.customCopyMeta(
                                        count: draft.sessions.length,
                                      ),
                                      style: AppTextStyles.captionSm.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              const SizedBox(height: AppSpacing.sm),

                              // Program name pill
                              Container(
                                constraints: const BoxConstraints(
                                  minHeight: AppSpacing.section,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.lg,
                                  vertical: AppSpacing.xs,
                                ),
                                decoration: BoxDecoration(
                                  color: surfacePill,
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.md,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: state.isEditingName
                                          ? TextField(
                                              controller: _nameController,
                                              focusNode: _nameFocusNode,
                                              autofocus: true,
                                              textInputAction:
                                                  TextInputAction.done,
                                              onChanged:
                                                  cubit.updateProgramName,
                                              onSubmitted: (_) => cubit
                                                  .toggleEditingName(false),
                                              style: AppTextStyles.bodyStrong
                                                  .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: colors.onSurface,
                                                  ),
                                              decoration: const InputDecoration(
                                                border: InputBorder.none,
                                                enabledBorder: InputBorder.none,
                                                focusedBorder: InputBorder.none,
                                                filled: false,
                                                contentPadding: EdgeInsets.zero,
                                                isDense: true,
                                              ),
                                            )
                                          : Text(
                                              draft.name,
                                              style: AppTextStyles.bodyStrong
                                                  .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: colors.onSurface,
                                                  ),
                                            ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    TextButton(
                                      onPressed: isSubmitting
                                          ? null
                                          : () {
                                              final nextEditing =
                                                  !state.isEditingName;
                                              cubit.toggleEditingName(
                                                nextEditing,
                                              );
                                              if (nextEditing) {
                                                _nameFocusNode.requestFocus();
                                              }
                                            },
                                      style: TextButton.styleFrom(
                                        minimumSize: Size.zero,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.sm,
                                          vertical: AppSpacing.xs,
                                        ),
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: Text(
                                        state.isEditingName
                                            ? t.onboarding.builder.doneAction
                                            : t.onboarding.builder.editAction,
                                        style: AppTextStyles.captionMd.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // Horizontal session tabs + "+ Day"
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    for (
                                      var i = 0;
                                      i < draft.sessions.length;
                                      i++
                                    ) ...[
                                      if (i > 0)
                                        const SizedBox(width: AppSpacing.sm),
                                      _DayTabPill(
                                        label: t.onboarding.builder.dayTabLabel(
                                          day: _dayShortTitle(
                                            t,
                                            draft.sessions[i].weekday,
                                          ),
                                          letter:
                                              draft.sessions[i].sessionLetter,
                                        ),
                                        isSelected: i == sessionIndex,
                                        minHeight: _tabMinHeight,
                                        unselectedBackground: surfacePill,
                                        onTap: isSubmitting
                                            ? () {}
                                            : () => cubit.selectSession(i),
                                      ),
                                    ],
                                    if (canAddDay) ...[
                                      const SizedBox(width: AppSpacing.sm),
                                      _AddDayPill(
                                        label: t.onboarding.builder.addDay,
                                        minHeight: _tabMinHeight,
                                        onTap: isSubmitting
                                            ? null
                                            : cubit.addDay,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),

                              // Active session heading
                              if (isLargeText) ...[
                                Text(
                                  activeSessionTitle,
                                  style: AppTextStyles.cardTitle.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colors.onSurface,
                                  ),
                                ),
                                Text(
                                  t.onboarding.builder.exercisesCount(
                                    count: session.exercises.length,
                                  ),
                                  style: AppTextStyles.captionMd.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ] else
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        activeSessionTitle,
                                        style: AppTextStyles.cardTitle.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: colors.onSurface,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Text(
                                      t.onboarding.builder.exercisesCount(
                                        count: session.exercises.length,
                                      ),
                                      style: AppTextStyles.captionMd.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              const SizedBox(height: AppSpacing.md),

                              // Validation error banner
                              if (state.errorMessage case final code?) ...[
                                _BuilderErrorBanner(
                                  message: _localizedError(t, code),
                                ),
                                const SizedBox(height: AppSpacing.md),
                              ],

                              // Exercise cards (reorderable)
                              if (session.exercises.isEmpty)
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(AppSpacing.xl),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: colors.outline),
                                  ),
                                  child: Text(
                                    t.onboarding.builder.emptySessionHint,
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.bodySm.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                )
                              else
                                ReorderableListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  buildDefaultDragHandles: false,
                                  itemCount: session.exercises.length,
                                  onReorderItem: cubit.reorderExercise,
                                  itemBuilder: (context, index) {
                                    final exercise = session.exercises[index];
                                    return Padding(
                                      key: ValueKey(exercise.uid),
                                      padding: EdgeInsets.only(
                                        bottom:
                                            index ==
                                                session.exercises.length - 1
                                            ? 0
                                            : AppSpacing.md,
                                      ),
                                      child: ProgramBuilderExerciseCard(
                                        index: index,
                                        exercise: exercise,
                                        enabled: !isSubmitting,
                                        onTapEditMetric: () => unawaited(
                                          _openMetricEditor(
                                            context,
                                            exerciseIndex: index,
                                            exercise: exercise,
                                          ),
                                        ),
                                        onRemove: () =>
                                            cubit.removeExercise(index),
                                      ),
                                    );
                                  },
                                ),
                              const SizedBox(height: AppSpacing.md),

                              // Drag/edit hint
                              Text(
                                t.onboarding.builder.reorderHint(
                                  count: session.exercises.length,
                                ),
                                textAlign: TextAlign.center,
                                style: AppTextStyles.captionSm.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // "+ Add Exercise from Catalog" outlined pill
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: isSubmitting
                                      ? null
                                      : () => unawaited(
                                          _openCatalogPicker(
                                            context,
                                            dayTabLabel: activeDayTabLabel,
                                            existingExerciseIds: session
                                                .exercises
                                                .map((e) => e.exerciseId)
                                                .toList(),
                                          ),
                                        ),
                                  child: Text(
                                    t.onboarding.builder.addExerciseFromCatalog,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Pinned bottom save footer
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      border: Border(top: BorderSide(color: dividerColor)),
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.xl.w,
                        AppSpacing.md.h,
                        AppSpacing.xl.w,
                        AppSpacing.md.h,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () => unawaited(cubit.saveAndActivate()),
                              child: isSubmitting
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: AppSpacing.lg,
                                          height: AppSpacing.lg,
                                          child: CircularProgressIndicator(
                                            strokeWidth: AppSpacing.xxs,
                                            color: colors.onPrimary,
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.sm),
                                        Flexible(child: Text(t.common.loading)),
                                      ],
                                    )
                                  : Text(t.onboarding.builder.saveAndActivate),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            t.onboarding.builder.footerNote,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.captionSm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DayTabPill extends StatelessWidget {
  const _DayTabPill({
    required this.label,
    required this.isSelected,
    required this.minHeight,
    required this.unselectedBackground,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final double minHeight;
  final Color unselectedBackground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Container(
            constraints: BoxConstraints(minHeight: minHeight),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: isSelected ? colors.primary : unselectedBackground,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTextStyles.captionMd.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? colors.onPrimary : colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddDayPill extends StatelessWidget {
  const _AddDayPill({
    required this.label,
    required this.minHeight,
    required this.onTap,
  });

  final String label;
  final double minHeight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      enabled: onTap != null,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Container(
            constraints: BoxConstraints(minHeight: minHeight),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: colors.outline),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTextStyles.captionMd.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BuilderErrorBanner extends StatelessWidget {
  const _BuilderErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(border: Border.all(color: AppColors.sale)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.error_outline,
              color: AppColors.sale,
              size: AppSpacing.lg,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: AppTextStyles.captionMd.copyWith(color: AppColors.sale),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
