import 'package:eidara/src/core/error/error_mapper.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/storage/hive/hive_initializer.dart';
import 'package:eidara/src/modules/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);

  final FirebaseAuthDataSource _dataSource;

  @override
  AuthUser? get currentUser => _dataSource.currentUser;

  @override
  Stream<AuthUser?> watchAuthState() => _dataSource.watchAuthState();

  @override
  Future<Result<AuthUser>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.signInWithEmail(
        email: email,
        password: password,
      );
      await _openUserNamespaceIfReady(user.uid);
      return Success(user);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<AuthUser>> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.registerWithEmail(
        fullName: fullName,
        email: email,
        password: password,
      );
      await _openUserNamespaceIfReady(user.uid);
      return Success(user);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<AuthUser>> signInWithGoogle() async {
    try {
      final user = await _dataSource.signInWithGoogle();
      await _openUserNamespaceIfReady(user.uid);
      return Success(user);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<AuthUser>> signInWithApple() async {
    try {
      final user = await _dataSource.signInWithApple();
      await _openUserNamespaceIfReady(user.uid);
      return Success(user);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> sendPasswordResetEmail({required String email}) async {
    try {
      await _dataSource.sendPasswordResetEmail(email: email);
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      final activeUid = _dataSource.currentUser?.uid;
      await _dataSource.signOut();
      if (activeUid != null && HiveInitializer.isInitialized) {
        await HiveInitializer.closeUserBoxes(activeUid);
      }
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  Future<void> _openUserNamespaceIfReady(String uid) async {
    if (!HiveInitializer.isInitialized) return;
    await HiveInitializer.openUserWorkoutsBox(uid);
  }
}
