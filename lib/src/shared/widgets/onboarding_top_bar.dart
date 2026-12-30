import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:eidara/src/shared/widgets/app_circular_back_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Top bar shared across onboarding steps (`SCR-005`–`SCR-009`).
///
/// Displays the brand mark (or optional back button for steps 2–5), a
/// segmented step progress indicator, and the optional `Skip` action.
class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({
    required this.currentStep,
    required this.totalSteps,
    required this.logoSemanticsLabel,
    super.key,
    this.skipLabel,
    this.onSkip,
    this.onBack,
  });

  /// Exact logo proportions extracted from `SCR-005 · Profile (Light/Dark).svg`.
  static const double logoWidth = 30;
  static const double logoHeight = 19.535;
  static const double _maxProgressWidth = 164;
  static const double _minTouchTarget = 44;

  final int currentStep;
  final int totalSteps;
  final String logoSemanticsLabel;
  final String? skipLabel;
  final VoidCallback? onSkip;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final inactiveColor = isDark
        ? AppColors.darkHairline
        : AppColors.hairlineSoft;

    final logoAsset = isDark
        ? Assets.images.eidaraLogoWhite
        : Assets.images.eidaraLogoBlack;

    return Row(
      children: [
        if (onBack != null)
          AppCircularBackButton(onPressed: onBack)
        else
          logoAsset.svg(
            width: logoWidth.w,
            height: logoHeight.w,
            semanticsLabel: logoSemanticsLabel,
          ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxProgressWidth),
              child: Semantics(
                label: '$currentStep / $totalSteps',
                child: Row(
                  children: [
                    for (var i = 0; i < totalSteps; i++) ...[
                      if (i > 0)
                        const SizedBox(width: AppSpacing.xs + AppSpacing.xxs),
                      Expanded(
                        child: Container(
                          height: AppSpacing.xs,
                          decoration: BoxDecoration(
                            color: i < currentStep
                                ? colors.onSurface
                                : inactiveColor,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        if (skipLabel != null)
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: colors.onSurfaceVariant,
              minimumSize: const Size(_minTouchTarget, _minTouchTarget),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              skipLabel!,
              style: AppTextStyles.captionMd.copyWith(
                color: onSkip == null
                    ? colors.onSurfaceVariant.withValues(alpha: 0.38)
                    : colors.onSurfaceVariant,
              ),
            ),
          )
        else
          const SizedBox(width: _minTouchTarget),
      ],
    );
  }
}
