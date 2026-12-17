import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart';
import 'package:eidara/src/modules/auth/domain/usecases/register_with_email.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_apple.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_email.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_google.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_out.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for authentication actions (`Rules.md` §6.1 & §6.3).
///
/// Delegates all business operations exclusively to pure-Dart domain Use Cases.
@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._checkAuthSession,
    this._signInWithEmail,
    this._registerWithEmail,
    this._signInWithGoogle,
    this._signInWithApple,
    this._signOut,
  ) : super(const AuthState.initial());

  /// Convenience constructor for screen-scoped `BlocProvider` wiring from a
  /// `RepositoryProvider`-injected [AuthRepository] (without calling `sl<T>()`
  /// inside widgets per `Rules.md` §7.6).
  factory AuthCubit.fromRepository(AuthRepository authRepository) {
    return AuthCubit(
      CheckAuthSession(authRepository),
      SignInWithEmail(authRepository),
      RegisterWithEmail(authRepository),
      SignInWithGoogle(authRepository),
      SignInWithApple(authRepository),
      SignOut(authRepository),
    );
  }

  final CheckAuthSession _checkAuthSession;
  final SignInWithEmail _signInWithEmail;
  final RegisterWithEmail _registerWithEmail;
  final SignInWithGoogle _signInWithGoogle;
  final SignInWithApple _signInWithApple;
  final SignOut _signOut;

  Future<void> checkSession() async {
    final result = await _checkAuthSession(const NoParams());
    if (isClosed) return;
    result.when(
      success: (user) {
        if (user != null) {
          emit(AuthState.authenticated(user));
        } else {
          emit(const AuthState.unauthenticated());
        }
      },
      error: (failure) =>
          emit(AuthState.failure(failure.message, code: failure.code)),
    );
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (state is AuthLoading) return;
    emit(const AuthState.loading());
    final result = await _signInWithEmail(
      SignInWithEmailParams(email: email, password: password),
    );
    if (isClosed) return;
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) =>
          emit(AuthState.failure(failure.message, code: failure.code)),
    );
  }

  Future<void> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    if (state is AuthLoading) return;
    emit(const AuthState.loading());
    final result = await _registerWithEmail(
      RegisterWithEmailParams(
        fullName: fullName,
        email: email,
        password: password,
      ),
    );
    if (isClosed) return;
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) =>
          emit(AuthState.failure(failure.message, code: failure.code)),
    );
  }

  Future<void> signInWithGoogle() async {
    if (state is AuthLoading) return;
    emit(const AuthState.loading());
    final result = await _signInWithGoogle(const NoParams());
    if (isClosed) return;
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) {
        if (failure.code == 'canceled') {
          emit(const AuthState.initial());
          return;
        }
        emit(AuthState.failure(failure.message, code: failure.code));
      },
    );
  }

  Future<void> signInWithApple() async {
    if (state is AuthLoading) return;
    emit(const AuthState.loading());
    final result = await _signInWithApple(const NoParams());
    if (isClosed) return;
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) {
        if (failure.code == 'canceled') {
          emit(const AuthState.initial());
          return;
        }
        emit(AuthState.failure(failure.message, code: failure.code));
      },
    );
  }

  Future<void> signOut() async {
    if (state is AuthLoading) return;
    emit(const AuthState.loading());
    final result = await _signOut(const NoParams());
    if (isClosed) return;
    result.when(
      success: (_) => emit(const AuthState.unauthenticated()),
      error: (failure) =>
          emit(AuthState.failure(failure.message, code: failure.code)),
    );
  }

  void clearError() {
    if (state is AuthError) {
      emit(const AuthState.initial());
    }
  }
}
