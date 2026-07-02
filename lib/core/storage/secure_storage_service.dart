import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:flutter_template/core/constants/app_constants.dart';

/// Abstraction over platform secure storage so feature code (and tests) never
/// touch [FlutterSecureStorage] directly.
abstract class SecureStorageService {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
  Future<bool> hasToken();

  Future<void> saveUserEmail(String email);
  Future<String?> getUserEmail();
  Future<void> setRememberMe(bool value);
  Future<bool> getRememberMe();

  /// Clears every persisted auth value. Called on logout.
  Future<void> clearAll();

  // Generic key/value passthroughs for feature-specific blobs (e.g. a cached
  // session JSON). Prefer the typed methods above when a field is shared.
  Future<void> write({required String key, required String value});
  Future<String?> read({required String key});
  Future<void> remove({required String key});
}

class SecureStorageServiceImpl implements SecureStorageService {
  SecureStorageServiceImpl({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock,
            ),
          );

  final FlutterSecureStorage _storage;

  @override
  Future<void> saveToken(String token) =>
      _storage.write(key: AppConstants.accessTokenKey, value: token);

  @override
  Future<String?> getToken() => _storage.read(key: AppConstants.accessTokenKey);

  @override
  Future<void> clearToken() =>
      _storage.delete(key: AppConstants.accessTokenKey);

  @override
  Future<bool> hasToken() =>
      _storage.containsKey(key: AppConstants.accessTokenKey);

  @override
  Future<void> saveUserEmail(String email) =>
      _storage.write(key: AppConstants.userEmailKey, value: email);

  @override
  Future<String?> getUserEmail() =>
      _storage.read(key: AppConstants.userEmailKey);

  @override
  Future<void> setRememberMe(bool value) async {
    // Secure storage values are strings; encode bool as '1'/'0'.
    await _storage.write(
      key: AppConstants.rememberMeKey,
      value: value ? '1' : '0',
    );
  }

  @override
  Future<bool> getRememberMe() async {
    final value = await _storage.read(key: AppConstants.rememberMeKey);
    return value == '1';
  }

  @override
  Future<void> clearAll() => _storage.deleteAll();

  @override
  Future<void> write({required String key, required String value}) =>
      _storage.write(key: key, value: value);

  @override
  Future<String?> read({required String key}) => _storage.read(key: key);

  @override
  Future<void> remove({required String key}) => _storage.delete(key: key);
}
