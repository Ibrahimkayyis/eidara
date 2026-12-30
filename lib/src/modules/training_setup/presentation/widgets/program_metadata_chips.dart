import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Metadata summary chips (`Bulking` / `Beginner` / `3 Days / Wk`) for
/// `SCR-009 · Program Preview` following `DESIGN.md` `badge-promo` /
/// `filter-chip` pill geometry (`AppRadius.lg`).
class ProgramMetadataChips extends StatelessWidget {
  const ProgramMetadataChips({
    required this.goalLabel,
    required this.levelLabel,
    required this.frequencyLabel,
    super.key,
  });

  final String goalLabel;
  final String levelLabel;
  final String frequencyLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        _MetadataPill(
          label: goalLabel,
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
        ),
        _MetadataPill(
          label: levelLabel,
          backgroundColor: colors.surfaceContainerHighest,
          foregroundColor: colors.onSurface,
        ),
        _MetadataPill(
          label: frequencyLabel,
          backgroundColor: colors.surfaceContainerHighest,
          foregroundColor: colors.onSurface,
        ),
      ],
    );
  }
}

class _MetadataPill extends StatelessWidget {
  const _MetadataPill({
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
