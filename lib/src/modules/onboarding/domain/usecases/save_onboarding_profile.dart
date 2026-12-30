import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';

/// Pure Dart use case saving canonical metric profile data (`FR-008`, `FR-010`).
class SaveOnboardingProfile implements UseCase<void, OnboardingProfile> {
  const SaveOnboardingProfile(this._repository);

  final OnboardingProfileRepository _repository;

  @override
  Future<Result<void>> call(OnboardingProfile params) {
    return _repository.saveProfile(params);
  }
}
