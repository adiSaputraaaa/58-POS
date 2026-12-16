import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../models/produk_model.dart';

class KonsumenApiService {
  KonsumenApiService(this._dio);

  final Dio _dio;

  Future<List<ProdukModel>> fetchKatalog({String? search}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/konsumen/produks',
        queryParameters: {
          if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        },
      );
      final list = response.data?['data'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map<String, dynamic>>()
          .map(ProdukModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
