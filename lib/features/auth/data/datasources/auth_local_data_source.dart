import 'dart:convert';

import 'package:flutter_template/core/storage/secure_storage_service.dart';
import 'package:flutter_template/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_template/features/auth/domain/entities/auth_session.dart';

/// Persists/restores the auth session in secure storage. Wraps the generic
/// [SecureStorageService] with auth-specific serialization.
class AuthLocalDataSource {
  const AuthLocalDataSource(this._storage);

  final SecureStorageService _storage;

  static const String _kSessionKey = 'auth_session_v1';

  Future<void> saveSession(AuthResponseModel response) async {
    final json = jsonEncode(response.toJson());
    await _storage.write(key: _kSessionKey, value: json);
    await _storage.saveToken(response.token);
  }

  /// Returns the persisted session, or [AuthSession.unauthenticated] if none.
  Future<AuthSession> readSession() async {
    final raw = await _storage.read(key: _kSessionKey);
    final token = await _storage.getToken();
    if (raw == null || token == null || token.isEmpty) {
      return AuthSession.unauthenticated;
    }
    try {
      final response = AuthResponseModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      return AuthSession(
        isAuthenticated: true,
        user: response.user,
        token: response.token,
      );
    } catch (_) {
      // Corrupt cache — treat as logged out rather than crashing on startup.
      return AuthSession.unauthenticated;
    }
  }

  Future<void> clearSession() async {
    await _storage.remove(key: _kSessionKey);
    await _storage.clearToken();
  }
}
