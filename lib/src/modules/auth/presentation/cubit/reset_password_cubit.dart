import 'dart:async';

import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/domain/usecases/send_password_reset_email.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Manages password reset link submission and the 45-second resend cooldown
/// for `SCR-004` (`FR-003` / `UF-02`).
@injectable
class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(
    this._sendPasswordResetEmail, {
    @ignoreParam this.initialCooldownSeconds = defaultCooldownSeconds,
    @ignoreParam this.tickInterval = defaultTickInterval,
  }) : super(const ResetPasswordState());

  factory ResetPasswordCubit.fromRepository(
    AuthRepository authRepository, {
    int initialCooldownSeconds = defaultCooldownSeconds,
    Duration tickInterval = defaultTickInterval,
  }) {
    return ResetPasswordCubit(
      SendPasswordResetEmail(authRepository),
      initialCooldownSeconds: initialCooldownSeconds,
      tickInterval: tickInterval,
    );
  }

  static const int defaultCooldownSeconds = 45;
  static const Duration defaultTickInterval = Duration(seconds: 1);

  final SendPasswordResetEmail _sendPasswordResetEmail;
  final int initialCooldownSeconds;
  final Duration tickInterval;

  Timer? _cooldownTimer;

  Future<void> sendResetLink(String email) async {
    if (state.isLoading) return;

    final trimmedEmail = email.trim();
    emit(state.copyWith(isLoading: true, errorMessage: null, errorCode: null));

    final result = await _sendPasswordResetEmail(
      SendPasswordResetEmailParams(email: trimmedEmail),
    );
    if (isClosed) return;

    result.when(
      success: (_) {
        emit(
          state.copyWith(
            isLoading: false,
            isSent: true,
            sentEmail: trimmedEmail,
            cooldownSeconds: initialCooldownSeconds,
            errorMessage: null,
            errorCode: null,
          ),
        );
        _startCooldownTimer();
      },
      error: (failure) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
            errorCode: failure.code,
          ),
        );
      },
    );
  }

  Future<void> resendResetLink() async {
    final email = state.sentEmail;
    if (state.isLoading || state.cooldownSeconds > 0 || email == null) return;
    await sendResetLink(email);
  }

  void clearError() {
    if (state.errorMessage != null || state.errorCode != null) {
      emit(state.copyWith(errorMessage: null, errorCode: null));
    }
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();
    if (initialCooldownSeconds <= 0) return;

    _cooldownTimer = Timer.periodic(tickInterval, (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }

      final nextSeconds = state.cooldownSeconds - 1;
      if (nextSeconds <= 0) {
        timer.cancel();
        emit(state.copyWith(cooldownSeconds: 0));
      } else {
        emit(state.copyWith(cooldownSeconds: nextSeconds));
      }
    });
  }

  @override
  Future<void> close() {
    _cooldownTimer?.cancel();
    return super.close();
  }
}
