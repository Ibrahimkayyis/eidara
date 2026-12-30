import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/onboarding/domain/usecases/save_onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/usecases/skip_onboarding_profile.dart';
import 'package:injectable/injectable.dart';

@module
abstract class OnboardingInjectionModule {
  @injectable
  SaveOnboardingProfile saveOnboardingProfile(
    OnboardingProfileRepository repository,
  ) => SaveOnboardingProfile(repository);

  @injectable
  SkipOnboardingProfile skipOnboardingProfile(
    OnboardingProfileRepository repository,
  ) => SkipOnboardingProfile(repository);
}
