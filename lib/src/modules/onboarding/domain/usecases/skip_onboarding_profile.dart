import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';

/// Pure Dart use case skipping optional body profile without saving
/// personal measurements (`FR-009`, `UF-03`).
class SkipOnboardingProfile implements UseCase<void, MeasurementUnit> {
  const SkipOnboardingProfile(this._repository);

  final OnboardingProfileRepository _repository;

  @override
  Future<Result<void>> call(MeasurementUnit params) {
    return _repository.skipProfile(unit: params);
  }
}
