import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_state.freezed.dart';

@freezed
abstract class ResetPasswordState with _$ResetPasswordState {
  const factory ResetPasswordState({
    @Default(false) bool isLoading,
    @Default(false) bool isSent,
    @Default(0) int cooldownSeconds,
    String? sentEmail,
    String? errorMessage,
    String? errorCode,
  }) = _ResetPasswordState;
}
