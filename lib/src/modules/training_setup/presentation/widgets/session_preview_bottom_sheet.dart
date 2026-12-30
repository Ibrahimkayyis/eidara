import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:material_ui/material_ui.dart';

/// Displays the session exercise breakdown bottom sheet matching
/// `Bottom Sheet Light.png` and `Bottom Sheet Dark.png`.
///
/// Returns `true` when the user taps **Customize This Session**, or `null`
/// when dismissed.
Future<bool?> showSessionPreviewBottomSheet({
  required BuildContext context,
  required String sessionLabel,
  required String focusTitle,
  required ProgramSessionPreview session,
  required void Function(ProgramExercisePreview exercise) onGuideTap,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => SessionPreviewBottomSheet(
      sessionLabel: sessionLabel,
      focusTitle: focusTitle,
      session: session,
      onGuideTap: onGuideTap,
    ),
  );
}

class SessionPreviewBottomSheet extends StatelessWidget {
  const SessionPreviewBottomSheet({
    required this.sessionLabel,
    required this.focusTitle,
    required this.session,
    required this.onGuideTap,
    super.key,
  });

  static const double _handleWidth = 36;
  static const double _handleHeight = AppSpacing.xs;
  static const double _closeTouchTarget = 44;
  static const double _closeCircleSize = 36;
  static const double _guideMinHeight = 32;
  static const double _numberColumnWidth = 28;
  static const double _maxHeightFraction = 0.88;

  final String sessionLabel;
  final String focusTitle;
  final ProgramSessionPreview session;
  final void Function(ProgramExercisePreview exercise) onGuideTap;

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

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final sheetColor = isDark ? AppColors.darkSurface : AppColors.canvas;
    final pillColor = isDark
        ? AppColors.darkSurfaceElevated
        : AppColors.softCloud;
    final dividerColor = isDark
        ? AppColors.darkHairline
        : AppColors.hairlineSoft;
    final handleColor = isDark ? AppColors.ash : AppColors.hairline;
    final maxHeight = MediaQuery.sizeOf(context).height * _maxHeightFraction;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: sheetColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.md),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.md,
                bottom: AppSpacing.sm,
              ),
              child: Center(
                child: Container(
                  width: _handleWidth,
                  height: _handleHeight,
                  decoration: BoxDecoration(
                    color: handleColor,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
              ),
            ),

            // Header: label + title + close button + summary pills
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sessionLabel,
                              style: AppTextStyles.captionSm.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.4,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              focusTitle,
                              style: AppTextStyles.cardTitle.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Semantics(
                        button: true,
                        label: t.onboarding.preview.closeSheetSemantics,
                        child: ExcludeSemantics(
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => Navigator.of(context).pop(false),
                              child: SizedBox(
                                width: _closeTouchTarget,
                                height: _closeTouchTarget,
                                child: Center(
                                  child: Container(
                                    width: _closeCircleSize,
                                    height: _closeCircleSize,
                                    decoration: BoxDecoration(
                                      color: pillColor,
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
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      _SheetSummaryPill(
                        label: t.onboarding.preview.exercisesCountPill(
                          count: session.exercises.length,
                        ),
                        backgroundColor: pillColor,
                        foregroundColor: colors.onSurface,
                      ),
                      _SheetSummaryPill(
                        label: t.onboarding.preview.totalSetsPill(
                          sets: session.totalSets,
                        ),
                        backgroundColor: pillColor,
                        foregroundColor: colors.onSurface,
                      ),
                      _SheetSummaryPill(
                        label: t.onboarding.preview.estimatedMinutesPill(
                          minutes: session.estimatedDurationMinutes,
                        ),
                        backgroundColor: pillColor,
                        foregroundColor: colors.onSurface,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
            Divider(color: dividerColor, height: 1, thickness: 1),

            // Numbered exercise list
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                itemCount: session.exercises.length,
                separatorBuilder: (_, _) =>
                    Divider(color: dividerColor, height: 1, thickness: 1),
                itemBuilder: (context, index) {
                  final exercise = session.exercises[index];
                  final orderLabel = (index + 1).toString().padLeft(2, '0');
                  final meta =
                      '${_muscleLabel(t, exercise.muscleGroup)} · '
                      '${_equipmentLabel(t, exercise.equipment)} · '
                      '${exercise.prescription} · '
                      '${exercise.restSeconds}s';

                  return _SheetExerciseTile(
                    orderLabel: orderLabel,
                    name: exercise.name,
                    meta: meta,
                    guideLabel: t.onboarding.preview.guideButton,
                    pillColor: pillColor,
                    onGuideTap: () => onGuideTap(exercise),
                  );
                },
              ),
            ),

            // Bottom primary CTA
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.lg,
                AppSpacing.xl,
                AppSpacing.lg + bottomPadding,
              ),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(t.onboarding.preview.customizeSession),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetSummaryPill extends StatelessWidget {
  const _SheetSummaryPill({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Text(
        label,
        style: AppTextStyles.captionSm.copyWith(
          fontWeight: FontWeight.w600,
          color: foregroundColor,
        ),
      ),
    );
  }
}

class _SheetExerciseTile extends StatelessWidget {
  const _SheetExerciseTile({
    required this.orderLabel,
    required this.name,
    required this.meta,
    required this.guideLabel,
    required this.pillColor,
    required this.onGuideTap,
  });

  final String orderLabel;
  final String name;
  final String meta;
  final String guideLabel;
  final Color pillColor;
  final VoidCallback onGuideTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isLargeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final guidePill = Semantics(
      button: true,
      label: '$guideLabel $name',
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onGuideTap,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Container(
              constraints: const BoxConstraints(
                minHeight: SessionPreviewBottomSheet._guideMinHeight,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: pillColor,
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
      ),
    );

    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: AppTextStyles.bodyStrong.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.onSurface,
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

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: isLargeText
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: SessionPreviewBottomSheet._numberColumnWidth,
                      ),
                      child: Text(
                        orderLabel,
                        style: AppTextStyles.captionMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(child: textBlock),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                guidePill,
              ],
            )
          : Row(
              children: [
                SizedBox(
                  width: SessionPreviewBottomSheet._numberColumnWidth,
                  child: Text(
                    orderLabel,
                    style: AppTextStyles.captionMd.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(child: textBlock),
                const SizedBox(width: AppSpacing.sm),
                guidePill,
              ],
            ),
    );
  }
}
