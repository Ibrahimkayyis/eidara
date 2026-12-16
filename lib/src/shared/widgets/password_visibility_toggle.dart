import 'package:eidara/gen/assets.gen.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Shared animated eye toggle for all password fields across Eidara.
///
/// Uses the monochrome eye SVG assets for Light & Dark modes and plays a
/// vertical blink transition when switching between hidden and visible states
/// (respecting `MediaQuery.disableAnimationsOf`).
class PasswordVisibilityToggle extends StatelessWidget {
  const PasswordVisibilityToggle({
    required this.obscureText,
    required this.onToggle,
    super.key,
    this.enabled = true,
  });

  /// `true` when password characters are masked (eye closed icon).
  final bool obscureText;

  /// Callback invoked when the user taps the eye toggle.
  final VoidCallback onToggle;

  /// Disables interaction and dims the icon while a form is submitting.
  final bool enabled;

  /// Exact icon size from `ic_eye_*.svg` (`24×24`).
  static const double iconSize = AppSpacing.xl;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final SvgGenImage iconAsset;
    if (obscureText) {
      iconAsset = isDark
          ? Assets.icons.icEyeClosedDarkGrey
          : Assets.icons.icEyeClosedLightGrey;
    } else {
      iconAsset = isDark
          ? Assets.icons.icEyeOpenWhite
          : Assets.icons.icEyeOpenBlack;
    }

    final tooltip = obscureText ? t.auth.showPassword : t.auth.hidePassword;

    return IconButton(
      onPressed: enabled ? onToggle : null,
      tooltip: tooltip,
      constraints: const BoxConstraints(
        minWidth: AppSpacing.section,
        minHeight: AppSpacing.section,
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      icon: Opacity(
        opacity: enabled ? 1 : 0.38,
        child: AnimatedSwitcher(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final blinkScaleY = Tween<double>(
              begin: 0.2,
              end: 1,
            ).animate(animation);
            return FadeTransition(
              opacity: animation,
              child: AnimatedBuilder(
                animation: blinkScaleY,
                builder: (context, innerChild) {
                  return Transform.scale(
                    scaleY: blinkScaleY.value,
                    child: innerChild,
                  );
                },
                child: child,
              ),
            );
          },
          child: KeyedSubtree(
            key: ValueKey<bool>(obscureText),
            child: iconAsset.svg(
              width: iconSize,
              height: iconSize,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    );
  }
}
