import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:material_ui/material_ui.dart';

/// Seven-day Mon–Sun circular toggle row for `SCR-008 · Weekly Schedule`
/// following `DESIGN.md` `button-icon-circular` (`rounded.full`) geometry.
class TrainingDaySelector extends StatelessWidget {
  const TrainingDaySelector({
    required this.selectedDays,
    required this.shortLabelBuilder,
    required this.fullLabelBuilder,
    required this.onToggle,
    super.key,
    this.enabled = true,
  });

  static const double _touchTarget = 44;
  static const double _circleSize = 40;

  final List<TrainingWeekday> selectedDays;
  final String Function(TrainingWeekday day) shortLabelBuilder;
  final String Function(TrainingWeekday day) fullLabelBuilder;
  final ValueChanged<TrainingWeekday> onToggle;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration = disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 160);

    return Row(
      children: [
        for (final day in TrainingWeekday.values)
          Expanded(
            child: _DayCircleButton(
              shortLabel: shortLabelBuilder(day),
              fullLabel: fullLabelBuilder(day),
              isSelected: selectedDays.contains(day),
              enabled: enabled,
              duration: duration,
              selectedBackground: colors.primary,
              unselectedBackground: colors.surfaceContainerHighest,
              selectedForeground: colors.onPrimary,
              unselectedForeground: colors.onSurfaceVariant,
              onTap: () => onToggle(day),
            ),
          ),
      ],
    );
  }
}

class _DayCircleButton extends StatelessWidget {
  const _DayCircleButton({
    required this.shortLabel,
    required this.fullLabel,
    required this.isSelected,
    required this.enabled,
    required this.duration,
    required this.selectedBackground,
    required this.unselectedBackground,
    required this.selectedForeground,
    required this.unselectedForeground,
    required this.onTap,
  });

  final String shortLabel;
  final String fullLabel;
  final bool isSelected;
  final bool enabled;
  final Duration duration;
  final Color selectedBackground;
  final Color unselectedBackground;
  final Color selectedForeground;
  final Color unselectedForeground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      enabled: enabled,
      label: fullLabel,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: enabled ? onTap : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: TrainingDaySelector._touchTarget,
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxs,
                  ),
                  child: AnimatedContainer(
                    duration: duration,
                    curve: Curves.easeOutCubic,
                    width: TrainingDaySelector._circleSize,
                    height: TrainingDaySelector._circleSize,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? selectedBackground
                          : unselectedBackground,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        shortLabel,
                        style: AppTextStyles.buttonSm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? selectedForeground
                              : unselectedForeground,
                        ),
                      ),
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
