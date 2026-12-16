import 'package:dio/dio.dart';

import '../../core/network/api_exception.dart';
import '../models/master_models.dart';
import '../models/pelanggan_model.dart';
import '../models/penjualan_model.dart';
import '../models/produk_model.dart';

class KasirLocationsResult {
  const KasirLocationsResult({
    required this.cabangs,
    required this.gudangs,
  });

  final List<CabangModel> cabangs;
  final List<GudangModel> gudangs;
}

class KasirApiService {
  KasirApiService(this._dio);

  final Dio _dio;

  Future<List<ProdukModel>> getProducts({
    String? search,
    int? cabangId,
    int? gudangId,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/kasir/products',
        queryParameters: {
          if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
          'cabang_id': ?cabangId,
          'gudang_id': ?gudangId,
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

  Future<KasirLocationsResult> getLocations() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/kasir/locations');
      final data = response.data?['data'] as Map<String, dynamic>? ?? const {};
      final cabangs = (data['cabangs'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(CabangModel.fromJson)
          .toList();
      final gudangs = (data['gudangs'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(GudangModel.fromJson)
          .toList();
      return KasirLocationsResult(cabangs: cabangs, gudangs: gudangs);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<List<KendaraanModel>> getKendaraans() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/kasir/kendaraans');
      final list = response.data?['data'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map<String, dynamic>>()
          .map(KendaraanModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<List<PelangganModel>> getCustomers({String? search}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/kasir/customers',
        queryParameters: {
          if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        },
      );
      final list = response.data?['data'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map<String, dynamic>>()
          .map(PelangganModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PelangganModel> storeCustomer({
    required String nama,
    String? nomorHp,
    String? alamat,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/kasir/customers',
        data: {
          'nama': nama,
          if (nomorHp != null && nomorHp.isNotEmpty) 'nomor_hp': nomorHp,
          if (alamat != null && alamat.isNotEmpty) 'alamat': alamat,
        },
      );
      return PelangganModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<PenjualanModel> checkout(Map<String, dynamic> payload) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/kasir/checkout',
        data: payload,
      );
      return PenjualanModel.fromJson(
        response.data?['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
