import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../../core/network/paginated_response.dart';
import '../models/pelanggan_model.dart';
import '../models/stok_driver_models.dart';

class OperasionalApiService {
  OperasionalApiService(this._dio);

  final Dio _dio;

  // --- Mutasi Stok ---
  Future<PaginatedResponse<MutasiStokModel>> fetchMutasiStoks({
    int page = 1,
    String? status,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/mutasi-stoks',
        queryParameters: {
          'page': page,
          if (status != null && status.isNotEmpty) 'status': status,
        },
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        MutasiStokModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<MutasiStokModel> terimaMutasi(int id, {required String status, String? keterangan}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/mutasi-stoks/$id/terima',
        data: {
          'status': status,
          if (keterangan != null && keterangan.isNotEmpty) 'keterangan': keterangan,
        },
      );
      return MutasiStokModel.fromJson(response.data?['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  // --- Stok Opname ---
  Future<PaginatedResponse<StokOpnameModel>> fetchOpname({
    required bool isGudang,
    int page = 1,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        isGudang ? '/opname/gudang' : '/opname/cabang',
        queryParameters: {'page': page},
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        StokOpnameModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  // --- Barang Rusak / Expired ---
  Future<PaginatedResponse<BarangRusakExpiredModel>> fetchBarangRusak({int page = 1}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/barang-rusak-expired',
        queryParameters: {'page': page},
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        BarangRusakExpiredModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  // --- Kendaraan & Kiriman Driver ---
  Future<PaginatedResponse<KendaraanModel>> fetchKendaraans({int page = 1}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/kendaraans',
        queryParameters: {'page': page},
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        KendaraanModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PaginatedResponse<DataKirimBarangModel>> fetchKirimanDriver({int page = 1}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/kiriman-driver',
        queryParameters: {'page': page},
      );
      return PaginatedResponse.fromLaravelJson(
        response.data?['data'] as Map<String, dynamic>,
        DataKirimBarangModel.fromJson,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  // --- Laporan ---
  Future<LaporanRingkasanModel> fetchLaporan({
    String? startDate,
    String? endDate,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/laporan/ringkasan',
        queryParameters: {
          'start_date': ?startDate,
          'end_date': ?endDate,
        },
      );
      final data = response.data?['data'] as Map<String, dynamic>? ?? const {};
      final ringkasan = data['ringkasan'] as Map<String, dynamic>? ?? const {};
      final cabang = (data['rekapan_cabang'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(RekapanItemModel.fromJson)
          .toList();
      final gudang = (data['rekapan_gudang'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(RekapanItemModel.fromJson)
          .toList();
      final sales = (data['rekapan_sales'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(RekapanItemModel.fromJson)
          .toList();

      return LaporanRingkasanModel.fromJson(ringkasan).copyWith(
        rekapanCabang: cabang,
        rekapanGudang: gudang,
        rekapanSales: sales,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
