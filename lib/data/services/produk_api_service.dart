import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../../core/network/paginated_response.dart';
import '../models/produk_model.dart';

class ProdukApiService {
  ProdukApiService(this._dio);

  final Dio _dio;

  Future<PaginatedResponse<ProdukModel>> fetchAll({
    int page = 1,
    String? search,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/produks',
        queryParameters: {
          'page': page,
          if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        },
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        ProdukModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<ProdukModel> create(Map<String, dynamic> payload) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/produks',
        data: payload,
      );
      return ProdukModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<ProdukModel> update(int id, Map<String, dynamic> payload) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '/produks/$id',
        data: payload,
      );
      return ProdukModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<void> delete(int id) async {
    try {
      await _dio.delete<void>('/produks/$id');
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<List<SatuanModel>> fetchSatuans({String? tipe}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/satuans',
        queryParameters: {
          if (tipe != null && tipe.isNotEmpty) 'tipe': tipe,
        },
      );
      final list = response.data?['data'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map<String, dynamic>>()
          .map(SatuanModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<SatuanModel> createSatuan({
    required String nama,
    required String tipe,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/satuans',
        data: {'nama': nama, 'tipe': tipe},
      );
      return SatuanModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
