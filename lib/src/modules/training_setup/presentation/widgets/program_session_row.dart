import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:material_ui/material_ui.dart';

/// Tappable disclosure row for a single recommended training session on
/// `SCR-009 · Program Preview`, following `DESIGN.md` `pdp-disclosure-row`
/// (sharp `0px` edges, flat surface, `1px` hairline dividers).
///
/// Tapping opens the Session Detail Bottom Sheet.
class ProgramSessionRow extends StatelessWidget {
  const ProgramSessionRow({
    required this.sessionLabel,
    required this.sessionMeta,
    required this.focusTitle,
    required this.exercises,
    required this.moreExercisesLabelBuilder,
    required this.onTap,
    super.key,
    this.showTopDivider = false,
    this.enabled = true,
  });

  static const int _collapsedPreviewCount = 3;

  final String sessionLabel;
  final String sessionMeta;
  final String focusTitle;
  final List<ProgramExercisePreview> exercises;
  final String Function(int remainingCount) moreExercisesLabelBuilder;
  final VoidCallback onTap;
  final bool showTopDivider;
  final bool enabled;

  String _collapsedSummary() {
    final previewItems = exercises
        .take(_collapsedPreviewCount)
        .map((e) => '${e.name} (${e.prescription})')
        .join(' · ');
    final remaining = exercises.length - _collapsedPreviewCount;
    if (remaining <= 0) return previewItems;
    return '$previewItems ${moreExercisesLabelBuilder(remaining)}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isLargeText = MediaQuery.textScalerOf(context).scale(1) > 1.35;

    final metaLabelStyle = AppTextStyles.captionSm.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: 0.4,
      color: colors.onSurfaceVariant,
    );

    final rightMeta = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            sessionMeta,
            style: AppTextStyles.captionSm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xxs),
        Icon(
          Icons.chevron_right,
          size: AppSpacing.lg,
          color: colors.onSurfaceVariant,
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTopDivider) const Divider(),
        Semantics(
          button: true,
          enabled: enabled,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: enabled ? onTap : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isLargeText) ...[
                      Text(sessionLabel, style: metaLabelStyle),
                      const SizedBox(height: AppSpacing.xxs),
                      rightMeta,
                    ] else
                      Row(
                        children: [
                          Expanded(
                            child: Text(sessionLabel, style: metaLabelStyle),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          rightMeta,
                        ],
                      ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      focusTitle,
                      style: AppTextStyles.bodyStrong.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      _collapsedSummary(),
                      style: AppTextStyles.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const Divider(),
      ],
    );
  }
}
