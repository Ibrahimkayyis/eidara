import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Manages initial splash session resolution with a short minimum display window
/// (1.2s) and explicit error/retry handling per `Userflow.md` UF-01.
@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(
    this._checkAuthSession, {
    @ignoreParam this.minimumDuration = defaultMinimumDuration,
  }) : super(const SplashState.loading());

  static const Duration defaultMinimumDuration = Duration(milliseconds: 1200);

  final CheckAuthSession _checkAuthSession;
  final Duration minimumDuration;

  Future<void> initialize() async {
    emit(const SplashState.loading());

    final (sessionResult, _) = await (
      _checkAuthSession(const NoParams()),
      Future<void>.delayed(minimumDuration),
    ).wait;

    if (isClosed) return;

    sessionResult.when(
      success: (user) {
        if (user != null) {
          emit(SplashState.authenticated(user));
        } else {
          emit(const SplashState.unauthenticated());
        }
      },
      error: (failure) => emit(SplashState.failure(failure.message)),
    );
  }
}
