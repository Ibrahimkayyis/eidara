import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Circular 40×40 back navigation button aligned with `DESIGN.md`
/// (`button-icon-circular`).
class AppCircularBackButton extends StatelessWidget {
  const AppCircularBackButton({
    required this.onPressed,
    super.key,
    this.tooltip,
  });

  final VoidCallback? onPressed;
  final String? tooltip;

  /// Visual diameter per `DESIGN.md` (`button-icon-circular: 40px`).
  static const double diameter = 40;
  static const double iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final resolvedTooltip = tooltip ?? Translations.of(context).common.back;

    return IconButton(
      onPressed: onPressed,
      tooltip: resolvedTooltip,
      style: IconButton.styleFrom(
        backgroundColor: colors.surfaceContainerHighest,
        foregroundColor: colors.onSurface,
        disabledBackgroundColor: colors.surfaceContainerHighest.withValues(
          alpha: 0.5,
        ),
        disabledForegroundColor: colors.onSurface.withValues(alpha: 0.38),
        fixedSize: const Size.square(diameter),
        padding: EdgeInsets.zero,
        shape: const CircleBorder(),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      constraints: const BoxConstraints(
        minWidth: AppSpacing.section,
        minHeight: AppSpacing.section,
      ),
      icon: const Icon(Icons.arrow_back, size: iconSize),
    );
  }
}
