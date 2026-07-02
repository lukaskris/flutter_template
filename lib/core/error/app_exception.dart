/// App-wide error type. The data layer maps every low-level failure (Dio,
/// socket, decode) into one of these; presentation never sees a raw exception.
sealed class AppException implements Exception {
  const AppException(this.message, {this.code});

  final String message;

  /// Optional HTTP or platform status code for logging.
  final int? code;

  @override
  String toString() => '$runtimeType: $message (${code ?? "no code"})';
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection.']);
}

final class TimeoutException extends AppException {
  const TimeoutException([super.message = 'The request took too long.']);
}

final class BadRequestException extends AppException {
  const BadRequestException(super.message, {super.code});
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Your session has expired.'])
    : super(code: 401);
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'The resource was not found.'])
    : super(code: 404);
}

final class ServerException extends AppException {
  const ServerException([super.message = 'Server error. Please try again.'])
    : super(code: 500);
}

final class UnknownException extends AppException {
  const UnknownException([super.message = 'Something went wrong.']);
}
