import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/exercise_catalog_picker_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/exercise_catalog_picker_state.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Offline multi-select Exercise Catalog Picker (`SCR-013b`, `UF-07`).
///
/// Matches `SCR-013b · Exercise Catalog Picker (Light)` and `(Dark)` using
/// design tokens from `DESIGN.md`.
@RoutePage()
class ExerciseCatalogPickerScreen extends StatelessWidget {
  const ExerciseCatalogPickerScreen({
    required this.sessionTabLabel,
    this.existingExerciseIds = const <String>[],
    super.key,
  });

  final String sessionTabLabel;
  final List<String> existingExerciseIds;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ExerciseCatalogPickerCubit(const StarterExerciseCatalog())
            ..initialize(existingExerciseIds: existingExerciseIds),
      child: ExerciseCatalogPickerView(sessionTabLabel: sessionTabLabel),
    );
  }
}

class ExerciseCatalogPickerView extends StatefulWidget {
  const ExerciseCatalogPickerView({
    required this.sessionTabLabel,
    this.onClose,
    this.onConfirm,
    super.key,
  });

  final String sessionTabLabel;
  final VoidCallback? onClose;
  final ValueChanged<List<ProgramExercisePreview>>? onConfirm;

  @override
  State<ExerciseCatalogPickerView> createState() =>
      _ExerciseCatalogPickerViewState();
}

class _ExerciseCatalogPickerViewState extends State<ExerciseCatalogPickerView> {
  static const double _closeTouchTarget = 44;
  static const double _closeCircleSize = 36;
  static const double _chipMinHeight = 32;
  static const double _filterMinHeight = 28;
  static const double _guideMinHeight = 28;
  static const double _toggleTouchTarget = 44;
  static const double _toggleCircleSize = 26;

  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleClose(BuildContext context) {
    if (widget.onClose != null) {
      widget.onClose!();
      return;
    }
    unawaited(context.router.maybePop());
  }

  void _handleConfirm(
    BuildContext context,
    List<ProgramExercisePreview> selected,
  ) {
    if (widget.onConfirm != null) {
      widget.onConfirm!(selected);
      return;
    }
    context.router.pop(selected);
  }

  String _categoryLabel(Translations t, CatalogMuscleCategory category) {
    return switch (category) {
      CatalogMuscleCategory.all => t.onboarding.catalogPicker.categories.all,
      CatalogMuscleCategory.chest =>
        t.onboarding.catalogPicker.categories.chest,
      CatalogMuscleCategory.back => t.onboarding.catalogPicker.categories.back,
      CatalogMuscleCategory.legs => t.onboarding.catalogPicker.categories.legs,
      CatalogMuscleCategory.shoulders =>
        t.onboarding.catalogPicker.categories.shoulders,
      CatalogMuscleCategory.arms => t.onboarding.catalogPicker.categories.arms,
      CatalogMuscleCategory.core => t.onboarding.catalogPicker.categories.core,
    };
  }

  String _muscleLabel(Translations t, ExerciseMuscleGroup muscle) {
    return switch (muscle) {
      ExerciseMuscleGroup.quads => t.onboarding.preview.muscles.quads,
      ExerciseMuscleGroup.chest => t.onboarding.preview.muscles.chest,
      ExerciseMuscleGroup.back => t.onboarding.preview.muscles.back,
      ExerciseMuscleGroup.shoulders => t.onboarding.preview.muscles.shoulders,
      ExerciseMuscleGroup.core => t.onboarding.preview.muscles.core,
      ExerciseMuscleGroup.hamstrings => t.onboarding.preview.muscles.hamstrings,
      ExerciseMuscleGroup.glutes => t.onboarding.preview.muscles.glutes,
      ExerciseMuscleGroup.calves => t.onboarding.preview.muscles.calves,
      ExerciseMuscleGroup.biceps => t.onboarding.preview.muscles.biceps,
      ExerciseMuscleGroup.triceps => t.onboarding.preview.muscles.triceps,
      ExerciseMuscleGroup.mobility => t.onboarding.preview.muscles.mobility,
    };
  }

  String _equipmentLabel(Translations t, ExerciseEquipment equipment) {
    return switch (equipment) {
      ExerciseEquipment.barbell => t.onboarding.preview.equipment.barbell,
      ExerciseEquipment.cable => t.onboarding.preview.equipment.cable,
      ExerciseEquipment.dumbbell => t.onboarding.preview.equipment.dumbbell,
      ExerciseEquipment.machine => t.onboarding.preview.equipment.machine,
      ExerciseEquipment.bodyweight => t.onboarding.preview.equipment.bodyweight,
    };
  }

  String _levelLabel(Translations t, ExperienceLevel level) {
    return switch (level) {
      ExperienceLevel.beginner => t.onboarding.preview.levelChip.beginner,
      ExperienceLevel.intermediate =>
        t.onboarding.preview.levelChip.intermediate,
      ExperienceLevel.advanced => t.onboarding.preview.levelChip.advanced,
    };
  }

  String _movementLabel(Translations t, ExerciseMovementFilter movement) {
    return switch (movement) {
      ExerciseMovementFilter.all => t.onboarding.catalogPicker.filterAll,
      ExerciseMovementFilter.compound =>
        t.onboarding.catalogPicker.typeCompound,
      ExerciseMovementFilter.isolation =>
        t.onboarding.catalogPicker.typeIsolation,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final surfacePill = isDark ? AppColors.darkSurface : AppColors.softCloud;
    final dividerColor = isDark
        ? AppColors.darkSurfaceElevated
        : AppColors.hairlineSoft;
    final successColor = isDark ? AppColors.successBright : AppColors.success;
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
      child: BlocBuilder<ExerciseCatalogPickerCubit, ExerciseCatalogPickerState>(
        builder: (context, state) {
          final cubit = context.read<ExerciseCatalogPickerCubit>();
          final selectedCount = state.selectedExerciseIds.length;
          final ctaLabel = switch (selectedCount) {
            0 => t.onboarding.catalogPicker.selectToAddCta,
            1 => t.onboarding.catalogPicker.addSingleCta(
              session: widget.sessionTabLabel,
            ),
            _ => t.onboarding.catalogPicker.addMultipleCta(
              count: selectedCount,
              session: widget.sessionTabLabel,
            ),
          };
          final resultsSummary = t.onboarding.catalogPicker.resultsSummary(
            category: _categoryLabel(t, state.selectedCategory).toUpperCase(),
            count: state.filteredExercises.length,
          );

          return Scaffold(
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header: X close + ADD EXERCISE + Reset
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.xl.w,
                      AppSpacing.sm.h,
                      AppSpacing.xl.w,
                      AppSpacing.sm.h,
                    ),
                    child: Row(
                      children: [
                        Semantics(
                          button: true,
                          label: t.onboarding.catalogPicker.closeSemantics,
                          child: ExcludeSemantics(
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => _handleClose(context),
                              child: SizedBox(
                                width: _closeTouchTarget,
                                height: _closeTouchTarget,
                                child: Center(
                                  child: Container(
                                    width: _closeCircleSize,
                                    height: _closeCircleSize,
                                    decoration: BoxDecoration(
                                      color: surfacePill,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.close,
                                      size: AppSpacing.lg,
                                      color: colors.onSurface,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            t.onboarding.catalogPicker.screenTitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.buttonSm.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            _searchController.clear();
                            cubit.resetFilters();
                          },
                          style: TextButton.styleFrom(
                            minimumSize: const Size(
                              _closeTouchTarget,
                              _closeTouchTarget,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                          ),
                          child: Text(
                            t.onboarding.catalogPicker.resetAction,
                            style: AppTextStyles.captionMd.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Scrollable search, filters, summary & exercise list
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Search pill
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xl.w,
                                ),
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: cubit.setQuery,
                                  style: AppTextStyles.bodySm.copyWith(
                                    color: colors.onSurface,
                                  ),
                                  decoration: InputDecoration(
                                    fillColor: surfacePill,
                                    hintText:
                                        t.onboarding.catalogPicker.searchHint,
                                    prefixIcon: Icon(
                                      Icons.search,
                                      color: colors.onSurfaceVariant,
                                      size: AppSpacing.lg,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.md,
                                      vertical: AppSpacing.md,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // Muscle category pills
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xl.w,
                                ),
                                child: Row(
                                  children: [
                                    for (
                                      var i = 0;
                                      i < CatalogMuscleCategory.values.length;
                                      i++
                                    ) ...[
                                      if (i > 0)
                                        const SizedBox(width: AppSpacing.xs),
                                      _CategoryChip(
                                        label: _categoryLabel(
                                          t,
                                          CatalogMuscleCategory.values[i],
                                        ),
                                        isSelected:
                                            state.selectedCategory ==
                                            CatalogMuscleCategory.values[i],
                                        unselectedColor: surfacePill,
                                        minHeight: _chipMinHeight,
                                        onTap: () => cubit.selectCategory(
                                          CatalogMuscleCategory.values[i],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // Dropdown filter pills (Equipment / Level / Type)
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xl.w,
                                ),
                                child: Row(
                                  children: [
                                    _DropdownFilterPill<ExerciseEquipment?>(
                                      label: t.onboarding.catalogPicker
                                          .equipmentFilter(
                                            value:
                                                state.selectedEquipment == null
                                                ? t
                                                      .onboarding
                                                      .catalogPicker
                                                      .filterAll
                                                : _equipmentLabel(
                                                    t,
                                                    state.selectedEquipment!,
                                                  ),
                                          ),
                                      minHeight: _filterMinHeight,
                                      items: [
                                        PopupMenuItem<ExerciseEquipment?>(
                                          child: Text(
                                            t
                                                .onboarding
                                                .catalogPicker
                                                .filterAll,
                                          ),
                                        ),
                                        for (final eq
                                            in ExerciseEquipment.values)
                                          PopupMenuItem<ExerciseEquipment?>(
                                            value: eq,
                                            child: Text(_equipmentLabel(t, eq)),
                                          ),
                                      ],
                                      onSelected: cubit.selectEquipment,
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    _DropdownFilterPill<ExperienceLevel?>(
                                      label: t.onboarding.catalogPicker
                                          .levelFilter(
                                            value: state.selectedLevel == null
                                                ? t
                                                      .onboarding
                                                      .catalogPicker
                                                      .filterAll
                                                : _levelLabel(
                                                    t,
                                                    state.selectedLevel!,
                                                  ),
                                          ),
                                      minHeight: _filterMinHeight,
                                      items: [
                                        PopupMenuItem<ExperienceLevel?>(
                                          child: Text(
                                            t
                                                .onboarding
                                                .catalogPicker
                                                .filterAll,
                                          ),
                                        ),
                                        for (final lv in ExperienceLevel.values)
                                          PopupMenuItem<ExperienceLevel?>(
                                            value: lv,
                                            child: Text(_levelLabel(t, lv)),
                                          ),
                                      ],
                                      onSelected: cubit.selectLevel,
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    _DropdownFilterPill<ExerciseMovementFilter>(
                                      label: t.onboarding.catalogPicker
                                          .typeFilter(
                                            value: _movementLabel(
                                              t,
                                              state.selectedMovementType,
                                            ),
                                          ),
                                      minHeight: _filterMinHeight,
                                      items: [
                                        for (final mv
                                            in ExerciseMovementFilter.values)
                                          PopupMenuItem<ExerciseMovementFilter>(
                                            value: mv,
                                            child: Text(_movementLabel(t, mv)),
                                          ),
                                      ],
                                      onSelected: cubit.selectMovementType,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // Results meta & selected count
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xl.w,
                                ),
                                child: isLargeText
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            resultsSummary,
                                            style: AppTextStyles.captionSm
                                                .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.4,
                                                  color:
                                                      colors.onSurfaceVariant,
                                                ),
                                          ),
                                          if (selectedCount > 0)
                                            Text(
                                              t.onboarding.catalogPicker
                                                  .selectedCount(
                                                    count: selectedCount,
                                                  ),
                                              style: AppTextStyles.captionSm
                                                  .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: successColor,
                                                  ),
                                            ),
                                        ],
                                      )
                                    : Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              resultsSummary,
                                              style: AppTextStyles.captionSm
                                                  .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    letterSpacing: 0.4,
                                                    color:
                                                        colors.onSurfaceVariant,
                                                  ),
                                            ),
                                          ),
                                          if (selectedCount > 0)
                                            Text(
                                              t.onboarding.catalogPicker
                                                  .selectedCount(
                                                    count: selectedCount,
                                                  ),
                                              style: AppTextStyles.captionSm
                                                  .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: successColor,
                                                  ),
                                            ),
                                        ],
                                      ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                            ],
                          ),
                        ),
                        if (state.filteredExercises.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.xl),
                                child: Text(
                                  t.onboarding.catalogPicker.emptyState,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.bodySm.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.xl.w,
                            ),
                            sliver: SliverList.separated(
                              itemCount: state.filteredExercises.length,
                              separatorBuilder: (_, _) => Divider(
                                color: dividerColor,
                                height: 1,
                                thickness: 1,
                              ),
                              itemBuilder: (context, index) {
                                final exercise = state.filteredExercises[index];
                                final isInSession = state.existingExerciseIds
                                    .contains(exercise.exerciseId);
                                final isSelected = state.selectedExerciseIds
                                    .contains(exercise.exerciseId);
                                final trackingLabel =
                                    exercise.equipment ==
                                        ExerciseEquipment.bodyweight
                                    ? t.onboarding.catalogPicker.trackingBw
                                    : t.onboarding.catalogPicker.trackingLoad;
                                final movementLabel = exercise.isCompound
                                    ? t.onboarding.catalogPicker.typeCompound
                                    : t.onboarding.catalogPicker.typeIsolation;
                                final meta =
                                    '${_muscleLabel(t, exercise.muscleGroup)} · '
                                    '${_equipmentLabel(t, exercise.equipment)} · '
                                    '$movementLabel · $trackingLabel';

                                return _CatalogExerciseTile(
                                  name: exercise.name,
                                  meta: meta,
                                  isInSession: isInSession,
                                  isSelected: isSelected,
                                  surfacePill: surfacePill,
                                  guideLabel: t.onboarding.preview.guideButton,
                                  inSessionLabel:
                                      t.onboarding.catalogPicker.inSessionBadge,
                                  toggleSemanticsLabel: isSelected
                                      ? t.onboarding.catalogPicker
                                            .deselectExerciseSemantics(
                                              name: exercise.name,
                                            )
                                      : t.onboarding.catalogPicker
                                            .selectExerciseSemantics(
                                              name: exercise.name,
                                            ),
                                  isLargeText: isLargeText,
                                  guideMinHeight: _guideMinHeight,
                                  toggleTouchTarget: _toggleTouchTarget,
                                  toggleCircleSize: _toggleCircleSize,
                                  onToggle: () => cubit.toggleExerciseSelection(
                                    exercise.exerciseId,
                                  ),
                                  onGuideTap: () {
                                    ScaffoldMessenger.of(context)
                                      ..hideCurrentSnackBar()
                                      ..showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            t.onboarding.preview
                                                .guideComingSoon(
                                                  name: exercise.name,
                                                ),
                                          ),
                                        ),
                                      );
                                  },
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Sticky bottom confirmation footer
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
                              onPressed: selectedCount == 0
                                  ? null
                                  : () => _handleConfirm(
                                      context,
                                      cubit.selectedExercises,
                                    ),
                              child: Text(ctaLabel),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            t.onboarding.catalogPicker.footerNote,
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

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.unselectedColor,
    required this.minHeight,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color unselectedColor;
  final double minHeight;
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
              color: isSelected ? colors.primary : unselectedColor,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTextStyles.captionSm.copyWith(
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

class _DropdownFilterPill<T> extends StatelessWidget {
  const _DropdownFilterPill({
    required this.label,
    required this.minHeight,
    required this.items,
    required this.onSelected,
  });

  final String label;
  final double minHeight;
  final List<PopupMenuEntry<T>> items;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return PopupMenuButton<T>(
      onSelected: onSelected,
      itemBuilder: (_) => items,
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTextStyles.captionSm.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(width: AppSpacing.xxs),
            Icon(
              Icons.arrow_drop_down,
              size: AppSpacing.lg,
              color: colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogExerciseTile extends StatelessWidget {
  const _CatalogExerciseTile({
    required this.name,
    required this.meta,
    required this.isInSession,
    required this.isSelected,
    required this.surfacePill,
    required this.guideLabel,
    required this.inSessionLabel,
    required this.toggleSemanticsLabel,
    required this.isLargeText,
    required this.guideMinHeight,
    required this.toggleTouchTarget,
    required this.toggleCircleSize,
    required this.onToggle,
    required this.onGuideTap,
  });

  final String name;
  final String meta;
  final bool isInSession;
  final bool isSelected;
  final Color surfacePill;
  final String guideLabel;
  final String inSessionLabel;
  final String toggleSemanticsLabel;
  final bool isLargeText;
  final double guideMinHeight;
  final double toggleTouchTarget;
  final double toggleCircleSize;
  final VoidCallback onToggle;
  final VoidCallback onGuideTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: AppTextStyles.bodyStrong.copyWith(
            fontWeight: FontWeight.w600,
            color: isInSession ? colors.onSurfaceVariant : colors.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          meta,
          style: AppTextStyles.captionSm.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );

    final actions = isInSession
        ? Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: surfacePill,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Text(
              inSessionLabel,
              style: AppTextStyles.captionSm.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.onSurfaceVariant,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onGuideTap,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: Container(
                    constraints: BoxConstraints(minHeight: guideMinHeight),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: surfacePill,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          guideLabel,
                          style: AppTextStyles.captionSm.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xxs),
                        Icon(
                          Icons.north_east,
                          size: AppSpacing.md,
                          color: colors.onSurface,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xxs),
              Semantics(
                button: true,
                selected: isSelected,
                label: toggleSemanticsLabel,
                child: ExcludeSemantics(
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onToggle,
                    child: SizedBox(
                      width: toggleTouchTarget,
                      height: toggleTouchTarget,
                      child: Center(
                        child: Container(
                          width: toggleCircleSize,
                          height: toggleCircleSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? colors.primary
                                : Colors.transparent,
                            border: isSelected
                                ? null
                                : Border.all(color: colors.outline, width: 1.5),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            isSelected ? Icons.check : Icons.add,
                            size: AppSpacing.lg,
                            color: isSelected
                                ? colors.onPrimary
                                : colors.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );

    return InkWell(
      onTap: isInSession ? null : onToggle,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: isLargeText
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textBlock,
                  const SizedBox(height: AppSpacing.sm),
                  actions,
                ],
              )
            : Row(
                children: [
                  Expanded(child: textBlock),
                  const SizedBox(width: AppSpacing.sm),
                  actions,
                ],
              ),
      ),
    );
  }
}
