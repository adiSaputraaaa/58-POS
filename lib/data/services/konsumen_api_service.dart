import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../../core/network/paginated_response.dart';
import '../models/produk_model.dart';

class KonsumenApiService {
  KonsumenApiService(this._dio);

  final Dio _dio;

  Future<PaginatedResponse<ProdukModel>> fetchKatalog({
    int page = 1,
    int perPage = 15,
    String? search,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/konsumen/produks',
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (search != null && search.trim().isNotEmpty)
            'search': search.trim(),
        },
      );
      final rawData = response.data?['data'];
      if (rawData is Map<String, dynamic>) {
        return PaginatedResponse.fromLaravelJson(rawData, ProdukModel.fromJson);
      }
      final list = rawData as List<dynamic>? ?? const [];
      final items = list
          .whereType<Map<String, dynamic>>()
          .map(ProdukModel.fromJson)
          .toList();
      return PaginatedResponse<ProdukModel>(
        items: items,
        currentPage: page,
        lastPage: page,
        total: items.length,
        perPage: perPage,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
