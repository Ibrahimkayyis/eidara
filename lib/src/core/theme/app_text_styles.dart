import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Typographic hierarchy derived from `DESIGN.md`.
///
/// Uses open-source Nike substitutes bundled offline in `assets/fonts/`:
/// - [displayFamily]: `BebasNeue` (display campaign substitute for Nike Futura ND)
/// - [uiFamily]: `Inter` (UI & body substitute for Helvetica Now)
abstract final class AppTextStyles {
  static const String displayFamily = 'BebasNeue';
  static const String uiFamily = 'Inter';

  static const TextStyle displayCampaign = TextStyle(
    fontFamily: displayFamily,
    fontSize: 96,
    fontWeight: FontWeight.w500,
    height: 0.9,
    letterSpacing: -0.48,
    color: AppColors.ink,
  );

  /// Mobile-scaled campaign display (48px at 0.9 line-height per `DESIGN.md`).
  static const TextStyle displayCampaignMobile = TextStyle(
    fontFamily: displayFamily,
    fontSize: 48,
    fontWeight: FontWeight.w500,
    height: 0.9,
    letterSpacing: -0.24,
    color: AppColors.ink,
  );

  static const TextStyle headingXl = TextStyle(
    fontFamily: uiFamily,
    fontSize: 32,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle headingLg = TextStyle(
    fontFamily: uiFamily,
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: uiFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.25,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle headingMd = TextStyle(
    fontFamily: uiFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: uiFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontFamily: uiFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle buttonLg = TextStyle(
    fontFamily: uiFamily,
    fontSize: 24,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
    color: AppColors.onPrimary,
  );

  static const TextStyle buttonMd = TextStyle(
    fontFamily: uiFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.onPrimary,
  );

  static const TextStyle buttonSm = TextStyle(
    fontFamily: uiFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.onPrimary,
  );

  static const TextStyle linkMd = TextStyle(
    fontFamily: uiFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 0,
    decoration: TextDecoration.underline,
    color: AppColors.ink,
  );

  static const TextStyle linkSm = TextStyle(
    fontFamily: uiFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0,
    decoration: TextDecoration.underline,
    color: AppColors.ink,
  );

  static const TextStyle bodySm = TextStyle(
    fontFamily: uiFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  static const TextStyle fieldLabel = TextStyle(
    fontFamily: uiFamily,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.ink,
  );

  static const TextStyle captionMd = TextStyle(
    fontFamily: uiFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  static const TextStyle captionSm = TextStyle(
    fontFamily: uiFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  /// Editorial brand tagline lockup used on Splash (`BECOME WHO YOU CHOOSE TO BE.`).
  static const TextStyle brandTagline = TextStyle(
    fontFamily: uiFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 2.2,
    color: AppColors.mute,
  );

  static const TextStyle utilityXs = TextStyle(
    fontFamily: uiFamily,
    fontSize: 9,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 0,
    color: AppColors.mute,
  );

  static TextTheme textTheme({
    required Color primaryText,
    required Color mutedText,
  }) {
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
