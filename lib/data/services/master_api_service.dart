import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../../core/network/paginated_response.dart';
import '../models/master_models.dart';
import '../models/pelanggan_model.dart';
import '../models/user_model.dart';

class MasterApiService {
  MasterApiService(this._dio);

  final Dio _dio;

  // --- Pelanggan ---
  Future<PaginatedResponse<PelangganModel>> fetchPelanggans({
    int page = 1,
    String? search,
  }) async => _fetchPaginated('/pelanggans', PelangganModel.fromJson, page: page, search: search);

  Future<PelangganModel> createPelanggan(Map<String, dynamic> data) async =>
      _postItem('/pelanggans', data, PelangganModel.fromJson);

  Future<PelangganModel> updatePelanggan(int id, Map<String, dynamic> data) async =>
      _putItem('/pelanggans/$id', data, PelangganModel.fromJson);

  Future<void> deletePelanggan(int id) => _deleteItem('/pelanggans/$id');

  // --- Supplier ---
  Future<PaginatedResponse<SupplierModel>> fetchSuppliers({
    int page = 1,
    String? search,
  }) async => _fetchPaginated('/suppliers', SupplierModel.fromJson, page: page, search: search);

  Future<SupplierModel> createSupplier(Map<String, dynamic> data) async =>
      _postItem('/suppliers', data, SupplierModel.fromJson);

  Future<SupplierModel> updateSupplier(int id, Map<String, dynamic> data) async =>
      _putItem('/suppliers/$id', data, SupplierModel.fromJson);

  Future<void> deleteSupplier(int id) => _deleteItem('/suppliers/$id');

  // --- Restock ---
  Future<PaginatedResponse<RestockModel>> fetchRestocks({
    int page = 1,
    String? search,
  }) async => _fetchPaginated('/restocks', RestockModel.fromJson, page: page, search: search);

  Future<RestockModel> createRestock(Map<String, dynamic> data) async =>
      _postItem('/restocks', data, RestockModel.fromJson);

  Future<void> deleteRestock(int id) => _deleteItem('/restocks/$id');

  // --- Cabang & Gudang ---
  Future<PaginatedResponse<CabangModel>> fetchCabangs({int page = 1}) async =>
      _fetchPaginated('/cabangs', CabangModel.fromJson, page: page);

  Future<CabangModel> createCabang(Map<String, dynamic> data) async =>
      _postItem('/cabangs', data, CabangModel.fromJson);

  Future<void> deleteCabang(int id) => _deleteItem('/cabangs/$id');

  Future<PaginatedResponse<GudangModel>> fetchGudangs({int page = 1}) async =>
      _fetchPaginated('/gudangs', GudangModel.fromJson, page: page);

  Future<GudangModel> createGudang(Map<String, dynamic> data) async =>
      _postItem('/gudangs', data, GudangModel.fromJson);

  Future<void> deleteGudang(int id) => _deleteItem('/gudangs/$id');

  // --- Users ---
  Future<PaginatedResponse<UserModel>> fetchUsers({
    int page = 1,
    String? search,
  }) async => _fetchPaginated('/users', UserModel.fromJson, page: page, search: search);

  Future<UserModel> createUser(Map<String, dynamic> data) async =>
      _postItem('/users', data, UserModel.fromJson);

  Future<UserModel> updateUser(int id, Map<String, dynamic> data) async =>
      _putItem('/users/$id', data, UserModel.fromJson);

  Future<void> deleteUser(int id) => _deleteItem('/users/$id');

  // --- Helpers ---
  Future<PaginatedResponse<T>> _fetchPaginated<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson, {
    int page = 1,
    String? search,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: {
          'page': page,
          if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        },
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<T> _postItem<T>(
    String path,
    Map<String, dynamic> payload,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(path, data: payload);
      return fromJson(response.data?['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<T> _putItem<T>(
    String path,
    Map<String, dynamic> payload,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(path, data: payload);
      return fromJson(response.data?['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<void> _deleteItem(String path) async {
    try {
      await _dio.delete<void>(path);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
