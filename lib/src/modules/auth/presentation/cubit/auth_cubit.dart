import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for authentication actions (Cubit-only per `Rules.md`).
@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepository) : super(const AuthState.initial());

  final AuthRepository _authRepository;

  void checkSession() {
    final user = _authRepository.currentUser;
    if (user != null) {
      emit(AuthState.authenticated(user));
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());
    final result = await _authRepository.signInWithEmail(
      email: email,
      password: password,
    );
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) => emit(AuthState.failure(failure.message)),
    );
  }

  Future<void> registerWithEmail({
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());
    final result = await _authRepository.registerWithEmail(
      email: email,
      password: password,
    );
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) => emit(AuthState.failure(failure.message)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthState.loading());
    final result = await _authRepository.signInWithGoogle();
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) => emit(AuthState.failure(failure.message)),
    );
  }

  Future<void> signInWithApple() async {
    emit(const AuthState.loading());
    final result = await _authRepository.signInWithApple();
    result.when(
      success: (user) => emit(AuthState.authenticated(user)),
      error: (failure) => emit(AuthState.failure(failure.message)),
    );
  }

  Future<void> signOut() async {
    emit(const AuthState.loading());
    final result = await _authRepository.signOut();
    result.when(
      success: (_) => emit(const AuthState.unauthenticated()),
      error: (failure) => emit(AuthState.failure(failure.message)),
    );
  }
}
