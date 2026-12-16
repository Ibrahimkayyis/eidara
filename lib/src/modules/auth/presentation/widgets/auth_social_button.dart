import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Visual variant for social authentication pill buttons in auth screens.
enum AuthSocialButtonVariant {
  /// Soft surface fill (`#F5F5F5` Light / `#1C1C1E` Dark) — used for Google.
  filled,

  /// Canvas fill with 1px hairline border (`#CACACB` / `#39393B`) — used for Apple.
  outlined,
}

/// Full-width or side-by-side monochrome social authentication pill button.
class AuthSocialButton extends StatelessWidget {
  const AuthSocialButton({
    required this.icon,
    required this.iconWidth,
    required this.iconHeight,
    required this.label,
    required this.variant,
    required this.onPressed,
    super.key,
    this.compact = false,
  });

  final SvgGenImage icon;
  final double iconWidth;
  final double iconHeight;
  final String label;
  final AuthSocialButtonVariant variant;
  final VoidCallback? onPressed;

  /// Enables tighter horizontal padding and icon spacing for side-by-side
  /// 2-column buttons (`SCR-003 · Register`).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final iconColor = onPressed == null
        ? colors.onSurface.withValues(alpha: 0.38)
        : colors.onSurface;

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        icon.svg(
          width: iconWidth,
          height: iconHeight,
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          excludeFromSemantics: true,
        ),
        SizedBox(width: compact ? AppSpacing.sm : AppSpacing.md),
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );

    final compactPadding = compact
        ? const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          )
        : null;

    return SizedBox(
      width: double.infinity,
      child: switch (variant) {
        AuthSocialButtonVariant.filled => ElevatedButton(
          onPressed: onPressed,
          style: compactPadding != null
              ? ElevatedButton.styleFrom(padding: compactPadding)
              : null,
          child: content,
        ),
        AuthSocialButtonVariant.outlined => OutlinedButton(
          onPressed: onPressed,
          style: compactPadding != null
              ? OutlinedButton.styleFrom(padding: compactPadding)
              : null,
          child: content,
        ),
      },
    );
  }
}
