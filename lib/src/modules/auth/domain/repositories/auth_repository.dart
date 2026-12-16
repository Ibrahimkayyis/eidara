import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';

abstract interface class AuthRepository {
  AuthUser? get currentUser;

  Stream<AuthUser?> watchAuthState();

  Future<Result<AuthUser>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> signInWithGoogle();

  Future<Result<AuthUser>> signInWithApple();

  Future<Result<void>> sendPasswordResetEmail({required String email});

  Future<Result<void>> signOut();
}
