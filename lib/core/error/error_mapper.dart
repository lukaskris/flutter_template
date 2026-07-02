import 'package:dio/dio.dart';

import 'package:flutter_template/core/error/app_exception.dart';

/// Translates a raw [DioException] into a user-friendly [AppException]. The UI
/// never inspects a Dio error directly.
AppException mapDioError(DioException error) {
  // Connectivity/socket failures (often surfaced by ConnectivityInterceptor).
  if (error.error is AppException) return error.error! as AppException;

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutException();
    case DioExceptionType.connectionError:
      return const NetworkException();
    case DioExceptionType.badCertificate:
      return const UnknownException('Secure connection failed.');
    case DioExceptionType.cancel:
      return const UnknownException('Request was cancelled.');
    case DioExceptionType.badResponse:
      return _fromResponse(error.response);
    case DioExceptionType.unknown:
      return UnknownException(error.message ?? 'Unexpected error.');
  }
}

AppException _fromResponse(Response<dynamic>? response) {
  final code = response?.statusCode ?? 0;
  final serverMessage = _extractMessage(response?.data);

  if (code == 401) {
    return UnauthorizedException(serverMessage ?? 'Your session has expired.');
  }
  if (code == 403) {
    return UnauthorizedException(
      serverMessage ?? 'You are not allowed to do this.',
    );
  }
  if (code == 404) {
    return NotFoundException(serverMessage ?? 'The resource was not found.');
  }
  if (code >= 500) {
    return const ServerException();
  }
  if (code >= 400) {
    return BadRequestException(serverMessage ?? 'Invalid request.', code: code);
  }
  return UnknownException(serverMessage ?? 'Something went wrong.');
}

String? _extractMessage(dynamic data) {
  if (data is Map<String, dynamic>) {
    final raw = data['message'] ?? data['error'];
    if (raw is String && raw.isNotEmpty) return raw;
  }
  if (data is String && data.isNotEmpty) return data;
  return null;
}
