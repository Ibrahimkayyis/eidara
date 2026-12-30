import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Two-option pill segmented toggle derived from `SCR-005 · Profile`.
class OnboardingSegmentedToggle<T> extends StatelessWidget {
  const OnboardingSegmentedToggle({
    required this.firstValue,
    required this.firstLabel,
    required this.secondValue,
    required this.secondLabel,
    required this.selectedValue,
    required this.onChanged,
    super.key,
    this.enabled = true,
  });

  final T firstValue;
  final String firstLabel;
  final T secondValue;
  final String secondLabel;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration = disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 180);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentItem(
              label: firstLabel,
              isSelected: selectedValue == firstValue,
              duration: duration,
              enabled: enabled,
              onTap: () => onChanged(firstValue),
            ),
          ),
          Expanded(
            child: _SegmentItem(
              label: secondLabel,
              isSelected: selectedValue == secondValue,
              duration: duration,
              enabled: enabled,
              onTap: () => onChanged(secondValue),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentItem extends StatelessWidget {
  const _SegmentItem({
    required this.label,
    required this.isSelected,
    required this.duration,
    required this.enabled,
    required this.onTap,
  });

  static const double _minSegmentHeight = 40;

  final String label;
  final bool isSelected;
  final Duration duration;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textColor = isSelected ? colors.onPrimary : colors.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: enabled,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(minHeight: _minSegmentHeight),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: isSelected ? colors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.buttonSm.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
