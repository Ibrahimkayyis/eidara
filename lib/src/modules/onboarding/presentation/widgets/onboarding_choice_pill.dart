import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Pill selection button used in `SCR-005 · Profile` (Gender selector)
/// following `DESIGN.md` `filter-chip` / `button-secondary` geometry.
class OnboardingChoicePill extends StatelessWidget {
  const OnboardingChoicePill({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.isMutedWhenUnselected = false,
    this.enabled = true,
  });

  static const double _minHeight = 44;

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isMutedWhenUnselected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration = disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 160);

    final backgroundColor = isSelected
        ? colors.primary
        : colors.surfaceContainerHighest;
    final foregroundColor = isSelected
        ? colors.onPrimary
        : (isMutedWhenUnselected ? colors.onSurfaceVariant : colors.onSurface);
    final fontWeight = isSelected || !isMutedWhenUnselected
        ? FontWeight.w600
        : FontWeight.w500;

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
            constraints: const BoxConstraints(minHeight: _minHeight),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.buttonSm.copyWith(
                fontWeight: fontWeight,
                color: foregroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
