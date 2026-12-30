import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/error/error_mapper.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/training_setup/data/datasources/training_setup_local_datasource.dart';
import 'package:eidara/src/modules/training_setup/data/datasources/training_setup_remote_datasource.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TrainingSetupRepository)
class TrainingSetupRepositoryImpl implements TrainingSetupRepository {
  const TrainingSetupRepositoryImpl(
    this._authRepository,
    this._localDataSource,
    this._remoteDataSource,
  );

  final AuthRepository _authRepository;
  final TrainingSetupLocalDataSource _localDataSource;
  final TrainingSetupRemoteDataSource _remoteDataSource;

  @override
  Future<Result<TrainingGoal?>> loadGoal() async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      return Success(_localDataSource.readGoal(uid));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> saveGoal(TrainingGoal goal) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeGoal(uid, goal);
      await _remoteDataSource.syncGoalBestEffort(uid, goal);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<ExperienceLevel?>> loadLevel() async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      return Success(_localDataSource.readLevel(uid));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> saveLevel(ExperienceLevel level) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeLevel(uid, level);
      await _remoteDataSource.syncLevelBestEffort(uid, level);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<WeeklySchedule?>> loadWeeklySchedule() async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      return Success(_localDataSource.readWeeklySchedule(uid));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> saveWeeklySchedule(WeeklySchedule schedule) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeWeeklySchedule(uid, schedule);
      await _remoteDataSource.syncWeeklyScheduleBestEffort(uid, schedule);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> completeSetup({
    required String programTemplateId,
    required bool customizeRequested,
  }) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeSetupCompleted(
        uid,
        programTemplateId: programTemplateId,
        customizeRequested: customizeRequested,
      );
      await _remoteDataSource.syncSetupCompletedBestEffort(
        uid,
        programTemplateId: programTemplateId,
        customizeRequested: customizeRequested,
      );
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<CustomProgramDraft?>> loadCustomProgram() async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      return Success(_localDataSource.readCustomProgram(uid));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> saveCustomProgram(CustomProgramDraft draft) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeCustomProgram(uid, draft);
      await _remoteDataSource.syncCustomProgramBestEffort(uid, draft);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> skipSetup() async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) {
      return const ErrorResult(
        AuthenticationFailure(message: 'No authenticated user session.'),
      );
    }

    try {
      await _localDataSource.writeSkipped(uid);
      await _remoteDataSource.syncSkippedBestEffort(uid);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }
}
