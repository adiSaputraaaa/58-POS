import 'package:dio/dio.dart';

import '../storage/token_storage_service.dart';

/// Attaches the Laravel Sanctum Bearer token from local storage to every
/// outgoing request and handles HTTP 401 responses by clearing stored tokens.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._tokenStorage,
    this.onUnauthorized,
  });

  final TokenStorage _tokenStorage;
  final void Function()? onUnauthorized;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Accept'] = 'application/json';
    final token = await _tokenStorage.readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      await _tokenStorage.clearToken();
      onUnauthorized?.call();
    }
    handler.next(err);
  }
}
