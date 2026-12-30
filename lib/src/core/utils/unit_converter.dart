/// Pure Dart unit conversion utilities (`Rules.md` §4.2).
///
/// Canonical values are always stored in metric (`cm`, `kg`). Display
/// formatting never mutates canonical stored values.
abstract final class UnitConverter {
  static const double cmPerFoot = 30.48;
  static const double lbsPerKg = 2.20462262185;

  static double cmToFeet(double cm) => cm / cmPerFoot;

  static double feetToCm(double feet) => feet * cmPerFoot;

  static double kgToLbs(double kg) => kg * lbsPerKg;

  static double lbsToKg(double lbs) => lbs / lbsPerKg;

  /// Parses a user-entered decimal string accepting either `.` or `,`
  /// as the decimal separator (e.g. Indonesian & English keyboards).
  static double? parseDecimal(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    final parsed = double.tryParse(normalized);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) return null;
    return parsed;
  }

  /// Formats a numeric value cleanly for text field display, stripping
  /// redundant trailing zeroes (e.g. `175.0` -> `175`, `5.70` -> `5.7`).
  static String formatNumber(double value, {int maxDecimals = 1}) {
    final fixed = value.toStringAsFixed(maxDecimals);
    if (!fixed.contains('.')) return fixed;
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
