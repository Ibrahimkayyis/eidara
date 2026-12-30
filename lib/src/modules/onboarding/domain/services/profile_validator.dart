import 'package:eidara/src/core/utils/unit_converter.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';

/// Domain validation error codes for optional profile body measurements.
enum ProfileFieldError { invalidNumber, outOfRange }

/// Pure Dart validation rules for `SCR-005 · Profile` (`FR-008`, `FR-010`).
///
/// Confirmed canonical metric bounds:
/// - Height: `100 – 250 cm` (`~3.28 – 8.20 ft`)
/// - Weight: `30 – 300 kg` (`~66.1 – 661.4 lbs`)
/// Empty inputs are always valid because every measurement is optional.
abstract final class ProfileValidator {
  static const double minHeightCm = 100;
  static const double maxHeightCm = 250;
  static const double minWeightKg = 30;
  static const double maxWeightKg = 300;

  /// Tolerance accounts for 2-decimal `ft` and 1-decimal `lbs` display
  /// rounding at the exact boundary (e.g. `3.28 ft` -> `99.97 cm`).
  static const double _imperialTolerance = 0.15;

  static ProfileFieldError? validateHeightInput(
    String raw,
    MeasurementUnit unit,
  ) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;

    final parsed = UnitConverter.parseDecimal(trimmed);
    if (parsed == null || parsed <= 0) {
      return ProfileFieldError.invalidNumber;
    }

    final cm = unit == MeasurementUnit.metric
        ? parsed
        : UnitConverter.feetToCm(parsed);
    final tolerance = unit == MeasurementUnit.imperial ? _imperialTolerance : 0;

    if (cm < minHeightCm - tolerance || cm > maxHeightCm + tolerance) {
      return ProfileFieldError.outOfRange;
    }
    return null;
  }

  static ProfileFieldError? validateWeightInput(
    String raw,
    MeasurementUnit unit,
  ) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;

    final parsed = UnitConverter.parseDecimal(trimmed);
    if (parsed == null || parsed <= 0) {
      return ProfileFieldError.invalidNumber;
    }

    final kg = unit == MeasurementUnit.metric
        ? parsed
        : UnitConverter.lbsToKg(parsed);
    final tolerance = unit == MeasurementUnit.imperial ? _imperialTolerance : 0;

    if (kg < minWeightKg - tolerance || kg > maxWeightKg + tolerance) {
      return ProfileFieldError.outOfRange;
    }
    return null;
  }
}
