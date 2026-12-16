import 'package:eidara/src/core/error/app_failure.dart';

/// Custom sealed Result type for all domain/repository operations (no fpdart).
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isError => this is ErrorResult<T>;

  R when<R>({
    required R Function(T data) success,
    required R Function(AppFailure failure) error,
  }) {
    return switch (this) {
      Success<T>(:final data) => success(data),
      ErrorResult<T>(:final failure) => error(failure),
    };
  }
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class ErrorResult<T> extends Result<T> {
  const ErrorResult(this.failure);

  final AppFailure failure;
}
