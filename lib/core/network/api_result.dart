import 'package:flutter_template/core/error/app_exception.dart';

/// Result wrapper for data-layer calls. Repositories return [ApiResult] so
/// usecases/presentation pattern-match instead of try/catch across layers.
sealed class ApiResult<T> {
  const ApiResult();

  /// Maps [ApiSuccess.data] and threads [ApiFailure.error] through unchanged.
  ApiResult<R> map<R>(R Function(T data) transform) => switch (this) {
    ApiSuccess<T>(:final data) => ApiSuccess(transform(data)),
    ApiFailure<T>(:final error) => ApiFailure(error),
  };

  /// Flat-maps the success value, keeping the first failure encountered.
  ApiResult<R> flatMap<R>(ApiResult<R> Function(T data) transform) =>
      switch (this) {
        ApiSuccess<T>(:final data) => transform(data),
        ApiFailure<T>(:final error) => ApiFailure(error),
      };
}

final class ApiSuccess<T> extends ApiResult<T> {
  const ApiSuccess(this.data);
  final T data;
}

final class ApiFailure<T> extends ApiResult<T> {
  const ApiFailure(this.error);
  final AppException error;
}
