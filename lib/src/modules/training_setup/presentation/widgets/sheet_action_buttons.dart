import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Symmetric Cancel / Apply action buttons for modal bottom sheets.
///
/// Overrides the default 32px horizontal `FilledButton` padding so two-column
/// actions stay equal-width, equal-height (`48px`), and centered on narrow
/// viewports without wrapping prematurely. Stacks vertically above `1.35x`
/// text scale for accessibility.
class SheetActionButtons extends StatelessWidget {
  const SheetActionButtons({
    required this.cancelLabel,
    required this.confirmLabel,
    required this.onCancel,
    required this.onConfirm,
    super.key,
  });

  static const double _stackTextScaleThreshold = 1.35;

  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final stackVertically =
        MediaQuery.textScalerOf(context).scale(1) > _stackTextScaleThreshold;
    final pillShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    );
    final borderColor = isDark ? AppColors.darkHairline : AppColors.hairline;
    final labelStyle = AppTextStyles.buttonSm.copyWith(
      fontWeight: FontWeight.w600,
    );

    if (stackVertically) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              minimumSize: const Size(double.infinity, AppSpacing.section),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              shape: pillShape,
              textStyle: labelStyle,
            ),
            onPressed: onConfirm,
            child: Text(confirmLabel, textAlign: TextAlign.center),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.onSurface,
              side: BorderSide(color: borderColor),
              minimumSize: const Size(double.infinity, AppSpacing.section),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              shape: pillShape,
              textStyle: labelStyle,
            ),
            onPressed: onCancel,
            child: Text(cancelLabel, textAlign: TextAlign.center),
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.onSurface,
              side: BorderSide(color: borderColor),
              fixedSize: const Size.fromHeight(AppSpacing.section),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              shape: pillShape,
              textStyle: labelStyle,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onCancel,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                cancelLabel,
                maxLines: 1,
                softWrap: false,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              fixedSize: const Size.fromHeight(AppSpacing.section),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              shape: pillShape,
              textStyle: labelStyle,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onConfirm,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                confirmLabel,
                maxLines: 1,
                softWrap: false,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
