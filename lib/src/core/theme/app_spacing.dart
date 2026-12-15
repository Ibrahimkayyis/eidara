/// 8px-base spacing scale from `DESIGN.md`.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 18;
  static const double xl = 24;
  static const double xxl = 30;
  static const double section = 48;
}

/// Border radius tokens from `DESIGN.md`.
///
/// Containers/cards use [none] (0px); search pills use [md] (24px);
/// all CTA pills and filter chips use [lg] (30px); circular icons and
/// swatch dots use [full] (9999px).
abstract final class AppRadius {
  static const double none = 0;
  static const double sm = 18;
  static const double md = 24;
  static const double lg = 30;
  static const double full = 9999;
}
