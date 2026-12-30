import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/services/profile_validator.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_profile_state.freezed.dart';

@freezed
abstract class OnboardingProfileState with _$OnboardingProfileState {
  const factory OnboardingProfileState({
    @Default(MeasurementUnit.metric) MeasurementUnit unit,
    ProfileGender? gender,
    double? canonicalHeightCm,
    double? canonicalWeightKg,
    @Default('') String heightInput,
    @Default('') String weightInput,
    ProfileFieldError? heightError,
    ProfileFieldError? weightError,
    @Default(false) bool isSubmitting,
    @Default(false) bool isCompleted,
    @Default(false) bool isSkipped,
    String? errorMessage,
  }) = _OnboardingProfileState;
}
