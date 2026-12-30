import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';

/// Contract for persisting optional onboarding profile data (`UF-03`).
abstract interface class OnboardingProfileRepository {
  Future<Result<OnboardingProfile?>> loadProfile();

  Future<Result<void>> saveProfile(OnboardingProfile profile);

  Future<Result<void>> skipProfile({required MeasurementUnit unit});
}
