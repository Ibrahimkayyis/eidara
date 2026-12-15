import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Typographic hierarchy derived from `DESIGN.md`.
///
/// Uses system sans-serif fallbacks until custom/substitute font assets
/// (e.g., Bebas Neue / Inter) are bundled in `assets/fonts/`.
abstract final class AppTextStyles {
  static const TextStyle displayCampaign = TextStyle(
    fontSize: 96,
    fontWeight: FontWeight.w500,
    height: 0.9,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  /// Mobile-scaled campaign display (48px at 0.9 line-height per `DESIGN.md`).
  static const TextStyle displayCampaignMobile = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w500,
    height: 0.9,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle headingXl = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle headingLg = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle headingMd = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle bodyMd = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle buttonLg = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
    color: AppColors.onPrimary,
  );

  static const TextStyle buttonMd = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.onPrimary,
  );

  static const TextStyle buttonSm = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.onPrimary,
  );

  static const TextStyle linkMd = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 0,
    decoration: TextDecoration.underline,
    color: AppColors.ink,
  );

  static const TextStyle captionMd = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  static const TextStyle captionSm = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  static const TextStyle utilityXs = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  static TextTheme textTheme({required Color primaryText, required Color mutedText}) {
    return TextTheme(
      displayLarge: displayCampaignMobile.copyWith(color: primaryText),
      headlineLarge: headingXl.copyWith(color: primaryText),
      headlineMedium: headingLg.copyWith(color: primaryText),
      headlineSmall: headingMd.copyWith(color: primaryText),
      titleMedium: bodyStrong.copyWith(color: primaryText),
      bodyLarge: bodyMd.copyWith(color: primaryText),
      bodyMedium: bodyMd.copyWith(color: primaryText),
      bodySmall: captionMd.copyWith(color: mutedText),
      labelLarge: buttonMd.copyWith(color: primaryText),
      labelMedium: buttonSm.copyWith(color: primaryText),
      labelSmall: captionSm.copyWith(color: mutedText),
    );
  }
}
