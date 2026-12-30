import 'package:equatable/equatable.dart';

/// Display & input unit system (`FR-010`, `Rules.md` §4.2).
enum MeasurementUnit { metric, imperial }

/// Optional gender selection used solely for conservative starting weight
/// estimation (`FR-008`, `PRD Q-010`).
enum ProfileGender { male, female, skip }

/// Pure Dart onboarding profile entity storing canonical metric values
/// (`heightCm`, `weightKg`) alongside preferred display [unit] (`UF-03`).
final class OnboardingProfile extends Equatable {
  const OnboardingProfile({
    this.unit = MeasurementUnit.metric,
    this.gender,
    this.heightCm,
    this.weightKg,
  });

  final MeasurementUnit unit;
  final ProfileGender? gender;
  final double? heightCm;
  final double? weightKg;

  bool get hasBodyMeasurements => heightCm != null || weightKg != null;

  @override
  List<Object?> get props => [unit, gender, heightCm, weightKg];
}
