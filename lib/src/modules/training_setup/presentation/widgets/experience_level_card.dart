import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Sharp-edged experience level selection card for `SCR-007 · Experience Level`
/// following `DESIGN.md` (`rounded.none` = 0px container, zero drop shadow).
class ExperienceLevelCard extends StatelessWidget {
  const ExperienceLevelCard({
    required this.title,
    required this.durationSubtitle,
    required this.description,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.enabled = true,
  });

  static const double _indicatorSize = AppSpacing.lg + AppSpacing.xs; // 22px
  static const double _checkIconSize = AppSpacing.md + AppSpacing.xxs; // 14px

  final String title;
  final String durationSubtitle;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration = disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 160);

    final borderColor = isSelected ? colors.onSurface : colors.outline;
    final borderWidth = isSelected ? AppSpacing.xxs : 1.0;
    final descriptionColor = isSelected
        ? (isDark ? AppColors.hairline : AppColors.charcoal)
        : colors.onSurfaceVariant;
    final unselectedRingColor = isDark ? AppColors.ash : AppColors.hairline;

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: enabled,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppRadius.none),
              border: Border.all(color: borderColor, width: borderWidth),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.cardTitle.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            durationSubtitle,
                            style: AppTextStyles.captionSm.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    AnimatedContainer(
                      duration: duration,
                      curve: Curves.easeOutCubic,
                      width: _indicatorSize,
                      height: _indicatorSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? colors.primary : Colors.transparent,
                        border: isSelected
                            ? null
                            : Border.all(
                                color: unselectedRingColor,
                                width: 1.5,
                              ),
                      ),
                      alignment: Alignment.center,
                      child: isSelected
                          ? Icon(
                              Icons.check,
                              size: _checkIconSize,
                              color: colors.onPrimary,
                            )
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  description,
                  style: AppTextStyles.bodySm.copyWith(color: descriptionColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
