import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:material_ui/material_ui.dart';

/// Quick preset pills (`2`, `3`, `5` days/week) for `SCR-008 · Weekly Schedule`
/// following `DESIGN.md` `filter-chip` / `button-secondary` geometry.
class WeeklyPresetSelector extends StatelessWidget {
  const WeeklyPresetSelector({
    required this.selectedTarget,
    required this.labelBuilder,
    required this.onSelect,
    super.key,
    this.enabled = true,
  });

  static const double _minHeight = 44;

  final int selectedTarget;
  final String Function(int days) labelBuilder;
  final ValueChanged<int> onSelect;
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
        for (var i = 0; i < WeeklySchedule.quickPresets.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _PresetPill(
              label: labelBuilder(WeeklySchedule.quickPresets[i]),
              isSelected: selectedTarget == WeeklySchedule.quickPresets[i],
              enabled: enabled,
              duration: duration,
              selectedBackground: colors.primary,
              unselectedBackground: colors.surfaceContainerHighest,
              selectedForeground: colors.onPrimary,
              unselectedForeground: colors.onSurface,
              onTap: () => onSelect(WeeklySchedule.quickPresets[i]),
            ),
          ),
        ],
      ],
    );
  }
}

class _PresetPill extends StatelessWidget {
  const _PresetPill({
    required this.label,
    required this.isSelected,
    required this.enabled,
    required this.duration,
    required this.selectedBackground,
    required this.unselectedBackground,
    required this.selectedForeground,
    required this.unselectedForeground,
    required this.onTap,
  });

  final String label;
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(
              minHeight: WeeklyPresetSelector._minHeight,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: isSelected ? selectedBackground : unselectedBackground,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.buttonSm.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? selectedForeground : unselectedForeground,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
