import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_template/core/config/env.dart';
import 'package:flutter_template/core/network/network_interceptors.dart';
import 'package:flutter_template/core/storage/secure_storage_service.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Builds the configured [Dio] instance used across the app.
///
/// Order of interceptors matters: connectivity runs first so offline requests
/// short-circuit before token lookup; auth runs next; logging last.
Dio createDio({
  required SecureStorageService secureStorage,
  Connectivity? connectivity,
  bool enableLogging = true,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.apiBaseUrl,
      connectTimeout: const Duration(milliseconds: Env.connectTimeoutMs),
      receiveTimeout: const Duration(milliseconds: Env.receiveTimeoutMs),
      sendTimeout: const Duration(milliseconds: Env.connectTimeoutMs),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      responseType: ResponseType.json,
    ),
  );

  dio.interceptors.addAll([
    ConnectivityInterceptor(connectivity ?? Connectivity()),
    AuthInterceptor(secureStorage),
  ]);

  if (enableLogging && Env.isDebug) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: false,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        compact: true,
        maxWidth: 120,
      ),
    );
  }

  return dio;
}
