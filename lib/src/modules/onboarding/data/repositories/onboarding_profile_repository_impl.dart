import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/error/error_mapper.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/onboarding/data/datasources/onboarding_profile_local_datasource.dart';
import 'package:eidara/src/modules/onboarding/data/datasources/onboarding_profile_remote_datasource.dart';
import 'package:eidara/src/modules/onboarding/domain/entities/onboarding_profile.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OnboardingProfileRepository)
class OnboardingProfileRepositoryImpl implements OnboardingProfileRepository {
  const OnboardingProfileRepositoryImpl(
    this._authRepository,
    this._localDataSource,
    this._remoteDataSource,
  );

  final AuthRepository _authRepository;
  final OnboardingProfileLocalDataSource _localDataSource;
  final OnboardingProfileRemoteDataSource _remoteDataSource;

  @override
  Future<Result<OnboardingProfile?>> loadProfile() async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      return Success(_localDataSource.readProfile(uid));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> saveProfile(OnboardingProfile profile) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeProfile(uid, profile);
      await _remoteDataSource.syncProfileBestEffort(uid, profile);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> skipProfile({required MeasurementUnit unit}) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    final skippedProfile = OnboardingProfile(unit: unit);
    try {
      await _localDataSource.writeProfile(uid, skippedProfile);
      await _remoteDataSource.syncProfileBestEffort(uid, skippedProfile);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }
}
