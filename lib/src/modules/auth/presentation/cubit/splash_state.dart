import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_state.freezed.dart';

@freezed
sealed class SplashState with _$SplashState {
  const factory SplashState.loading() = SplashLoading;
  const factory SplashState.authenticated(AuthUser user) = SplashAuthenticated;
  const factory SplashState.unauthenticated() = SplashUnauthenticated;
  const factory SplashState.failure(String message) = SplashFailure;
}
