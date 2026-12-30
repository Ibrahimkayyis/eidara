import 'package:eidara/src/core/utils/unit_converter.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/onboarding/domain/services/profile_validator.dart';
import 'package:eidara/src/modules/onboarding/domain/usecases/save_onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/usecases/skip_onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/presentation/cubit/onboarding_profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-005 · Profile` (`FR-007`–`FR-011`, `UF-03`).
///
/// Stores canonical metric values (`canonicalHeightCm`, `canonicalWeightKg`)
/// and converts only display strings when switching units so repeated toggles
/// never cause rounding drift (`Rules.md` §4.2.4).
@injectable
class OnboardingProfileCubit extends Cubit<OnboardingProfileState> {
  OnboardingProfileCubit(
    this._saveOnboardingProfile,
    this._skipOnboardingProfile,
  ) : super(const OnboardingProfileState());

  factory OnboardingProfileCubit.fromRepository(
    OnboardingProfileRepository repository,
  ) {
    return OnboardingProfileCubit(
      SaveOnboardingProfile(repository),
      SkipOnboardingProfile(repository),
    );
  }

  final SaveOnboardingProfile _saveOnboardingProfile;
  final SkipOnboardingProfile _skipOnboardingProfile;

  void selectUnit(MeasurementUnit unit) {
    if (state.unit == unit || state.isSubmitting) return;

    final nextHeightInput = state.canonicalHeightCm == null
        ? state.heightInput
        : _formatHeight(state.canonicalHeightCm!, unit);
    final nextWeightInput = state.canonicalWeightKg == null
        ? state.weightInput
        : _formatWeight(state.canonicalWeightKg!, unit);

    emit(
      state.copyWith(
        unit: unit,
        heightInput: nextHeightInput,
        weightInput: nextWeightInput,
        heightError: state.canonicalHeightCm == null
            ? state.heightError
            : ProfileValidator.validateHeightInput(nextHeightInput, unit),
        weightError: state.canonicalWeightKg == null
            ? state.weightError
            : ProfileValidator.validateWeightInput(nextWeightInput, unit),
        errorMessage: null,
      ),
    );
  }

  void selectGender(ProfileGender gender) {
    if (state.isSubmitting) return;
    emit(state.copyWith(gender: gender, errorMessage: null));
  }

  void updateHeightInput(String raw) {
    final parsed = UnitConverter.parseDecimal(raw);
    final canonicalCm = parsed == null || parsed <= 0
        ? null
        : (state.unit == MeasurementUnit.metric
              ? parsed
              : UnitConverter.feetToCm(parsed));

    emit(
      state.copyWith(
        heightInput: raw,
        canonicalHeightCm: canonicalCm,
        heightError: null,
        errorMessage: null,
      ),
    );
  }

  void updateWeightInput(String raw) {
    final parsed = UnitConverter.parseDecimal(raw);
    final canonicalKg = parsed == null || parsed <= 0
        ? null
        : (state.unit == MeasurementUnit.metric
              ? parsed
              : UnitConverter.lbsToKg(parsed));

    emit(
      state.copyWith(
        weightInput: raw,
        canonicalWeightKg: canonicalKg,
        weightError: null,
        errorMessage: null,
      ),
    );
  }

  Future<void> submit() async {
    if (state.isSubmitting) return;

    final heightError = ProfileValidator.validateHeightInput(
      state.heightInput,
      state.unit,
    );
    final weightError = ProfileValidator.validateWeightInput(
      state.weightInput,
      state.unit,
    );

    if (heightError != null || weightError != null) {
      emit(
        state.copyWith(
          heightError: heightError,
          weightError: weightError,
          errorMessage: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isSubmitting: true,
        heightError: null,
        weightError: null,
        errorMessage: null,
      ),
    );

    final profile = OnboardingProfile(
      unit: state.unit,
      gender: state.gender == ProfileGender.skip ? null : state.gender,
      heightCm: state.canonicalHeightCm,
      weightKg: state.canonicalWeightKg,
    );

    final result = await _saveOnboardingProfile(profile);
    if (isClosed) return;

    result.when(
      success: (_) =>
          emit(state.copyWith(isSubmitting: false, isCompleted: true)),
      error: (failure) => emit(
        state.copyWith(isSubmitting: false, errorMessage: failure.message),
      ),
    );
  }

  Future<void> skip() async {
    if (state.isSubmitting) return;
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _skipOnboardingProfile(state.unit);
    if (isClosed) return;

    result.when(
      success: (_) =>
          emit(state.copyWith(isSubmitting: false, isSkipped: true)),
      error: (failure) => emit(
        state.copyWith(isSubmitting: false, errorMessage: failure.message),
      ),
    );
  }

  void resetNavigationFlags() {
    if (state.isCompleted || state.isSkipped) {
      emit(state.copyWith(isCompleted: false, isSkipped: false));
    }
  }

  String _formatHeight(double cm, MeasurementUnit unit) {
    return switch (unit) {
      MeasurementUnit.metric => UnitConverter.formatNumber(cm),
      MeasurementUnit.imperial => UnitConverter.formatNumber(
        UnitConverter.cmToFeet(cm),
        maxDecimals: 2,
      ),
    };
  }

  String _formatWeight(double kg, MeasurementUnit unit) {
    return switch (unit) {
      MeasurementUnit.metric => UnitConverter.formatNumber(kg),
      MeasurementUnit.imperial => UnitConverter.formatNumber(
        UnitConverter.kgToLbs(kg),
      ),
    };
  }
}
