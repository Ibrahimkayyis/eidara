import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/core/utils/unit_converter.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:material_ui/material_ui.dart';

/// Sharp-edged (`0px`) editable exercise card for `SCR-013 · Program Builder`,
/// matching `SCR-013 · Program Builder (Light).png` & `(Dark).png` and
/// `DESIGN.md` (`rounded.none`, `1px` hairline border, zero drop shadow).
class ProgramBuilderExerciseCard extends StatelessWidget {
  const ProgramBuilderExerciseCard({
    required this.index,
    required this.exercise,
    required this.onTapEditMetric,
    required this.onRemove,
    super.key,
    this.enabled = true,
  });

  static const double _removeTouchTarget = 40;

  final int index;
  final EditableProgramExercise exercise;
  final VoidCallback onTapEditMetric;
  final VoidCallback onRemove;
  final bool enabled;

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

  String _equipmentDetail(
    Translations t,
    ExerciseEquipment equipment, {
    required bool isCompound,
  }) {
    return switch (equipment) {
      ExerciseEquipment.barbell =>
        isCompound
            ? t.onboarding.preview.equipmentDetail.barbellCompound
            : t.onboarding.preview.equipmentDetail.barbellIsolation,
      ExerciseEquipment.cable =>
        t.onboarding.preview.equipmentDetail.cableMachine,
      ExerciseEquipment.dumbbell =>
        isCompound
            ? t.onboarding.preview.equipmentDetail.dumbbellCompound
            : t.onboarding.preview.equipmentDetail.dumbbellIsolation,
      ExerciseEquipment.machine =>
        isCompound
            ? t.onboarding.preview.equipmentDetail.machineCompound
            : t.onboarding.preview.equipmentDetail.machineIsolation,
      ExerciseEquipment.bodyweight =>
        t.onboarding.preview.equipmentDetail.bodyweight,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.darkSurface : AppColors.canvas;
    final cellColor = isDark
        ? AppColors.darkSurfaceElevated
        : AppColors.softCloud;
    final borderColor = isDark ? AppColors.darkHairline : AppColors.hairline;
    final estColor = isDark ? AppColors.successBright : AppColors.success;
    final isLargeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final subtitle =
        '${_muscleLabel(t, exercise.muscleGroup)} · '
        '${_equipmentDetail(t, exercise.equipment, isCompound: exercise.isCompound)}';
    final loadValue = exercise.loadKg == null
        ? t.onboarding.builder.bodyweightShort
        : '${UnitConverter.formatNumber(exercise.loadKg!)} kg';

    final setsCell = _MetricCell(
      label: t.onboarding.builder.setsLabel,
      value: '${exercise.sets}',
      backgroundColor: cellColor,
      onTap: enabled ? onTapEditMetric : null,
    );
    final repsCell = _MetricCell(
      label: t.onboarding.builder.repsLabel,
      value: exercise.repRange,
      backgroundColor: cellColor,
      onTap: enabled ? onTapEditMetric : null,
    );
    final loadCell = _MetricCell(
      label: t.onboarding.builder.loadLabel,
      badge: exercise.isEstimatedLoad && exercise.loadKg != null
          ? t.onboarding.builder.estBadge
          : null,
      badgeColor: estColor,
      value: loadValue,
      backgroundColor: cellColor,
      onTap: enabled ? onTapEditMetric : null,
    );
    final restCell = _MetricCell(
      label: t.onboarding.builder.restLabel,
      value: '${exercise.restSeconds}s',
      backgroundColor: cellColor,
      onTap: enabled ? onTapEditMetric : null,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppRadius.none),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                enabled: enabled,
                child: Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: Icon(
                    Icons.drag_indicator,
                    size: AppSpacing.lg,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name,
                      style: AppTextStyles.bodyStrong.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: AppTextStyles.captionSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Semantics(
                button: true,
                enabled: enabled,
                label: t.onboarding.builder.removeExerciseSemantics(
                  name: exercise.name,
                ),
                child: ExcludeSemantics(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: enabled ? onRemove : null,
                      child: SizedBox(
                        width: _removeTouchTarget,
                        height: _removeTouchTarget,
                        child: Icon(
                          Icons.close,
                          size: AppSpacing.lg,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (isLargeText) ...[
            Row(
              children: [
                Expanded(child: setsCell),
                const SizedBox(width: AppSpacing.xs),
                Expanded(child: repsCell),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(child: loadCell),
                const SizedBox(width: AppSpacing.xs),
                Expanded(child: restCell),
              ],
            ),
          ] else
            Row(
              children: [
                Expanded(flex: 3, child: setsCell),
                const SizedBox(width: AppSpacing.xs),
                Expanded(flex: 4, child: repsCell),
                const SizedBox(width: AppSpacing.xs),
                Expanded(flex: 5, child: loadCell),
                const SizedBox(width: AppSpacing.xs),
                Expanded(flex: 3, child: restCell),
              ],
            ),
        ],
      ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.label,
    required this.value,
    required this.backgroundColor,
    this.badge,
    this.badgeColor,
    this.onTap,
  });

  final String label;
  final String? badge;
  final Color? badgeColor;
  final String value;
  final Color backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: AppTextStyles.utilityXs.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (badge != null) ...[
                      const SizedBox(width: AppSpacing.xxs),
                      Text(
                        badge!,
                        style: AppTextStyles.utilityXs.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: badgeColor ?? colors.onSurface,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: AppTextStyles.captionMd.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
