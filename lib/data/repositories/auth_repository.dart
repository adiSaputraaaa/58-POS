import '../../core/storage/token_storage_service.dart';
import '../models/user_model.dart';
import '../services/auth_api_service.dart';

class AuthRepository {
  AuthRepository({
    required this._apiService,
    required this._tokenStorage,
  });

  final AuthApiService _apiService;
  final TokenStorage _tokenStorage;

  Future<UserModel> login({
    required String login,
    required String password,
  }) async {
    final result = await _apiService.login(login: login, password: password);
    await _tokenStorage.saveToken(result.token);
    return result.user;
  }

  Future<UserModel?> restoreSession() async {
    final token = await _tokenStorage.readToken();
    if (token == null || token.isEmpty) {
      return null;
    }
    try {
      return await _apiService.me();
    } catch (_) {
      await _tokenStorage.clearToken();
      return null;
    }
  }

  Future<void> logout() async {
    try {
      await _apiService.logout();
    } catch (_) {
      // Ignore network errors on logout; always clear local token.
    } finally {
      await _tokenStorage.clearToken();
    }
  }

  Future<void> clearLocalSession() => _tokenStorage.clearToken();
}
