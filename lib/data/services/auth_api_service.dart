import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../models/user_model.dart';

class AuthApiService {
  AuthApiService(this._dio);

  final Dio _dio;

  Future<LoginResponseModel> login({
    required String login,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/login',
        data: {'login': login, 'password': password},
      );
      final body = response.data ?? const <String, dynamic>{};
      return LoginResponseModel.fromJson(body);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<UserModel> me() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/user');
      final data = response.data?['data'] as Map<String, dynamic>;
      return UserModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post<void>('/logout');
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
