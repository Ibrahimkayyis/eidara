import 'package:material_ui/material_ui.dart';

/// Color tokens derived from `DESIGN.md` (Nike design system).
///
/// Chrome relies ~95% on [ink], [canvas], and [softCloud]. Chromatic accents
/// are reserved for semantic status ([sale], [success], [info]) and sparse
/// category/swatch indicators.
abstract final class AppColors {
  // Brand & Core Surfaces
  static const Color primary = Color(0xFF111111);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color canvas = Color(0xFFFFFFFF);
  static const Color softCloud = Color(0xFFF5F5F5);

  // Neutral Text & Borders
  static const Color ink = Color(0xFF111111);
  static const Color charcoal = Color(0xFF39393B);
  static const Color ash = Color(0xFF4B4B4D);
  static const Color mute = Color(0xFF707072);
  static const Color stone = Color(0xFF9E9EA0);
  static const Color hairline = Color(0xFFCACACB);
  static const Color hairlineSoft = Color(0xFFE5E5E5);

  // Dark Mode Surfaces (for Eidara light/dark/system theme support)
  static const Color darkCanvas = Color(0xFF111111);
  static const Color darkSurface = Color(0xFF1C1C1E);
  static const Color darkSurfaceElevated = Color(0xFF2C2C2E);
  static const Color darkHairline = Color(0xFF39393B);

  // Semantic Status
  static const Color sale = Color(0xFFD30005);
  static const Color saleBright = Color(0xFFFF5A5F);
  static const Color saleDeep = Color(0xFF780700);
  static const Color success = Color(0xFF007D48);
  static const Color successBright = Color(0xFF1EAA52);
  static const Color info = Color(0xFF1151FF);
  static const Color infoDeep = Color(0xFF0034E3);

  // Category / Swatch Accents (never for primary chrome or text)
  static const Color accentPink = Color(0xFFED1AA0);
  static const Color accentPinkSoft = Color(0xFFFFB0DD);
  static const Color accentPurpleSoft = Color(0xFFBEAFFD);
  static const Color accentPurplePale = Color(0xFFD6D1FF);
  static const Color accentTeal = Color(0xFF0A7281);
  static const Color accentPinkDeep = Color(0xFF4C012D);
}
