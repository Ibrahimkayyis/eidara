import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Underlined inline text link shared across authentication screens
/// (`Forgot password?`, `Create Account`, `Sign In`).
class AuthInlineLink extends StatelessWidget {
  const AuthInlineLink({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = onPressed == null
        ? colors.onSurface.withValues(alpha: 0.38)
        : colors.onSurface;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: foreground,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.sm,
        ),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        label,
        style: AppTextStyles.linkSm.copyWith(
          color: foreground,
          decorationColor: foreground,
        ),
      ),
    );
  }
}
