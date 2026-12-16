import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstract storage contract for Sanctum token persistence (easily testable).
abstract interface class TokenStorage {
  Future<void> saveToken(String token);
  Future<String?> readToken();
  Future<void> clearToken();
}

/// Persists Laravel Sanctum Bearer tokens in encrypted local storage.
class TokenStorageService implements TokenStorage {
  TokenStorageService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const String _tokenKey = 'sanctum_access_token';
  final FlutterSecureStorage _storage;

  @override
  Future<void> saveToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  @override
  Future<String?> readToken() => _storage.read(key: _tokenKey);

  @override
  Future<void> clearToken() => _storage.delete(key: _tokenKey);
}
