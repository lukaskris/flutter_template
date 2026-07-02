import 'package:equatable/equatable.dart';

import 'package:flutter_template/core/error/app_exception.dart';

/// Presentation-facing error value. UI consumes [message] and [retryable] — it
/// never inspects exception subtypes or stack traces.
class Failure extends Equatable {
  const Failure({
    required this.message,
    this.retryable = true,
    this.kind = FailureKind.unknown,
  });

  final String message;
  final bool retryable;
  final FailureKind kind;

  @override
  List<Object?> get props => [message, retryable, kind];
}

enum FailureKind { network, auth, notFound, server, validation, unknown }

extension AppExceptionFailureX on AppException {
  Failure toFailure() {
    final (kind, retryable) = switch (this) {
      NetworkException() => (FailureKind.network, true),
      TimeoutException() => (FailureKind.network, true),
      UnauthorizedException() => (FailureKind.auth, false),
      NotFoundException() => (FailureKind.notFound, false),
      BadRequestException() => (FailureKind.validation, true),
      ServerException() => (FailureKind.server, true),
      UnknownException() => (FailureKind.unknown, true),
    };
    return Failure(message: message, retryable: retryable, kind: kind);
  }
}
