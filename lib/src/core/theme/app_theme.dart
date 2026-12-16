import 'package:eidara/src/core/theme/app_colors.dart';
import 'package:eidara/src/core/theme/app_spacing.dart';
import 'package:eidara/src/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Application [ThemeData] configured from `DESIGN.md` (Nike design system).
abstract final class AppTheme {
  static ThemeData light() {
    const colorScheme = ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.softCloud,
      surfaceContainerHighest: AppColors.softCloud,
      onSurfaceVariant: AppColors.mute,
      outline: AppColors.hairline,
      outlineVariant: AppColors.hairlineSoft,
      error: AppColors.sale,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackground: AppColors.canvas,
      surfaceVariant: AppColors.softCloud,
      primaryText: AppColors.ink,
      mutedText: AppColors.mute,
      dividerColor: AppColors.hairline,
      bottomHairlineColor: AppColors.hairlineSoft,
      primaryButtonBg: AppColors.ink,
      primaryButtonFg: AppColors.onPrimary,
      secondaryButtonBg: AppColors.softCloud,
      secondaryButtonFg: AppColors.ink,
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.onPrimary,
      onPrimary: AppColors.ink,
      secondary: AppColors.darkSurface,
      onSecondary: AppColors.onPrimary,
      surface: AppColors.darkCanvas,
      surfaceContainerHighest: AppColors.darkSurface,
      onSurfaceVariant: AppColors.stone,
      outline: AppColors.darkHairline,
      outlineVariant: AppColors.ash,
      error: AppColors.sale,
      onError: AppColors.onPrimary,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackground: AppColors.darkCanvas,
      surfaceVariant: AppColors.darkSurface,
      primaryText: AppColors.onPrimary,
      mutedText: AppColors.stone,
      dividerColor: AppColors.darkHairline,
      bottomHairlineColor: AppColors.darkHairline,
      primaryButtonBg: AppColors.onPrimary,
      primaryButtonFg: AppColors.ink,
      secondaryButtonBg: AppColors.darkSurface,
      secondaryButtonFg: AppColors.onPrimary,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required Color surfaceVariant,
    required Color primaryText,
    required Color mutedText,
    required Color dividerColor,
    required Color bottomHairlineColor,
    required Color primaryButtonBg,
    required Color primaryButtonFg,
    required Color secondaryButtonBg,
    required Color secondaryButtonFg,
  }) {
    final pillShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: AppTextStyles.textTheme(
        primaryText: primaryText,
        mutedText: mutedText,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: primaryText,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: AppTextStyles.headingMd.copyWith(color: primaryText),
        shape: Border(bottom: BorderSide(color: bottomHairlineColor)),
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(),
      ),
      dividerTheme: DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryButtonBg,
          foregroundColor: primaryButtonFg,
          elevation: 0,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          shape: pillShape,
          textStyle: AppTextStyles.buttonMd,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryButtonBg,
          foregroundColor: secondaryButtonFg,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          shape: pillShape,
          textStyle: AppTextStyles.buttonMd,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryText,
          side: BorderSide(color: dividerColor),
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: pillShape,
          textStyle: AppTextStyles.buttonMd,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scaffoldBackground,
        selectedColor: primaryButtonBg,
        labelStyle: AppTextStyles.buttonSm.copyWith(color: primaryText),
        secondaryLabelStyle: AppTextStyles.buttonSm.copyWith(
          color: primaryButtonFg,
        ),
        side: BorderSide(color: dividerColor),
        shape: pillShape,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        showCheckmark: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: primaryText, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.sale, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.sale, width: 2),
        ),
        errorStyle: AppTextStyles.captionSm.copyWith(color: AppColors.sale),
        hintStyle: AppTextStyles.bodyMd.copyWith(color: mutedText),
      ),
    );
  }
}
