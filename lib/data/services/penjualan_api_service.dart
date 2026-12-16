import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../../core/network/paginated_response.dart';
import '../models/master_models.dart';
import '../models/pelanggan_model.dart';
import '../models/penjualan_model.dart';
import '../models/user_model.dart';

class PenjualanFilterOptions {
  const PenjualanFilterOptions({
    this.cabangs = const [],
    this.gudangs = const [],
    this.kendaraans = const [],
    this.salesUsers = const [],
  });

  final List<CabangModel> cabangs;
  final List<GudangModel> gudangs;
  final List<KendaraanModel> kendaraans;
  final List<UserModel> salesUsers;
}

class PenjualanApiService {
  PenjualanApiService(this._dio);

  final Dio _dio;

  Future<PaginatedResponse<PenjualanModel>> fetchAll({
    int page = 1,
    String? search,
    String? tipe,
    String? status,
    String? metode,
    String? statusVerifikasi,
    int? cabangId,
    int? gudangId,
    int? kendaraanId,
    int? userId,
    String? startDate,
    String? endDate,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/penjualans',
        queryParameters: {
          'page': page,
          if (search != null && search.trim().isNotEmpty)
            'search': search.trim(),
          if (tipe != null && tipe.isNotEmpty) 'tipe': tipe,
          if (status != null && status.isNotEmpty) 'status': status,
          if (metode != null && metode.isNotEmpty) 'metode': metode,
          if (statusVerifikasi != null && statusVerifikasi.isNotEmpty)
            'status_verifikasi': statusVerifikasi,
          'cabang_id': ?cabangId,
          'gudang_id': ?gudangId,
          'kendaraan_id': ?kendaraanId,
          'user_id': ?userId,
          if (startDate != null && startDate.isNotEmpty)
            'start_date': startDate,
          if (endDate != null && endDate.isNotEmpty) 'end_date': endDate,
        },
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        PenjualanModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PenjualanFilterOptions> fetchFilterOptions() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/penjualans/filter-options',
      );
      final data = response.data?['data'] as Map<String, dynamic>? ?? const {};
      final cabangs = (data['cabangs'] as List<dynamic>? ?? const [])
          .map((e) => CabangModel.fromJson(e as Map<String, dynamic>))
          .toList();
      final gudangs = (data['gudangs'] as List<dynamic>? ?? const [])
          .map((e) => GudangModel.fromJson(e as Map<String, dynamic>))
          .toList();
      final kendaraans = (data['kendaraans'] as List<dynamic>? ?? const [])
          .map((e) => KendaraanModel.fromJson(e as Map<String, dynamic>))
          .toList();
      final salesUsers = (data['sales_users'] as List<dynamic>? ?? const [])
          .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return PenjualanFilterOptions(
        cabangs: cabangs,
        gudangs: gudangs,
        kendaraans: kendaraans,
        salesUsers: salesUsers,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PenjualanModel> fetchById(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/penjualans/$id');
      return PenjualanModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PenjualanModel> updateStatusPembayaran(
    int id, {
    required String statusPembayaran,
  }) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/penjualans/$id',
        data: {'status_pembayaran': statusPembayaran},
      );
      return PenjualanModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PenjualanModel> verifikasi(int id) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/penjualans/$id/verifikasi',
      );
      return PenjualanModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<void> delete(int id) async {
    try {
      await _dio.delete<void>('/penjualans/$id');
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
