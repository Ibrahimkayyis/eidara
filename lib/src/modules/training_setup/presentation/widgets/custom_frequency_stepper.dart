import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:material_ui/material_ui.dart';

/// Custom 1–7 days/week stepper pill for `SCR-008 · Weekly Schedule`
/// following `DESIGN.md` `search-pill` (`rounded.md` = 24px) geometry.
class CustomFrequencyStepper extends StatelessWidget {
  const CustomFrequencyStepper({
    required this.label,
    required this.valueLabel,
    required this.weeklyTarget,
    required this.decreaseSemanticsLabel,
    required this.increaseSemanticsLabel,
    required this.onDecrement,
    required this.onIncrement,
    super.key,
    this.enabled = true,
  });

  static const double _touchTarget = 44;
  static const double _circleSize = 32;
  static const double _disabledOpacity = 0.38;

  final String label;
  final String valueLabel;
  final int weeklyTarget;
  final String decreaseSemanticsLabel;
  final String increaseSemanticsLabel;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final canDecrement = enabled && weeklyTarget > WeeklySchedule.minDays;
    final canIncrement = enabled && weeklyTarget < WeeklySchedule.maxDays;
    final isLargeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final labelWidget = Text(
      label,
      style: AppTextStyles.captionMd.copyWith(color: colors.onSurfaceVariant),
    );

    final stepperControls = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepperCircleButton(
          icon: Icons.remove,
          semanticsLabel: decreaseSemanticsLabel,
          enabled: canDecrement,
          onTap: onDecrement,
        ),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: AppSpacing.section),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  valueLabel,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyStrong.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
        _StepperCircleButton(
          icon: Icons.add,
          semanticsLabel: increaseSemanticsLabel,
          enabled: canIncrement,
          onTap: onIncrement,
        ),
      ],
    );

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: AppSpacing.section),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        isLargeText ? AppSpacing.sm : AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: isLargeText
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                labelWidget,
                const SizedBox(height: AppSpacing.xs),
                Align(alignment: Alignment.centerRight, child: stepperControls),
              ],
            )
          : Row(
              children: [
                Expanded(child: labelWidget),
                const SizedBox(width: AppSpacing.sm),
                stepperControls,
              ],
            ),
    );
  }
}

class _StepperCircleButton extends StatelessWidget {
  const _StepperCircleButton({
    required this.icon,
    required this.semanticsLabel,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String semanticsLabel;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticsLabel,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: enabled ? onTap : null,
            child: SizedBox(
              width: CustomFrequencyStepper._touchTarget,
              height: CustomFrequencyStepper._touchTarget,
              child: Center(
                child: Opacity(
                  opacity: enabled
                      ? 1
                      : CustomFrequencyStepper._disabledOpacity,
                  child: Container(
                    width: CustomFrequencyStepper._circleSize,
                    height: CustomFrequencyStepper._circleSize,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.outline),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      icon,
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
    );
  }
}
