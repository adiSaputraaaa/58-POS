import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.errors = const {},
  });

  final String message;
  final int? statusCode;
  final Map<String, List<String>> errors;

  factory ApiException.fromDioException(DioException error) {
    final response = error.response;
    final statusCode = response?.statusCode;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final rawErrors = data['errors'];
      final parsedErrors = <String, List<String>>{};
      if (rawErrors is Map) {
        for (final entry in rawErrors.entries) {
          final key = entry.key.toString();
          final val = entry.value;
          if (val is List) {
            parsedErrors[key] = val.map((e) => e.toString()).toList();
          } else if (val != null) {
            parsedErrors[key] = [val.toString()];
          }
        }
      }

      final firstFieldError = parsedErrors.values
          .expand((list) => list)
          .cast<String?>()
          .firstWhere((e) => e != null && e.isNotEmpty, orElse: () => null);

      final message = firstFieldError ??
          data['message']?.toString() ??
          _defaultMessageForStatus(statusCode);

      return ApiException(
        message: message,
        statusCode: statusCode,
        errors: parsedErrors,
      );
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Koneksi ke server melebihi batas waktu. Coba lagi.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          message: 'Tidak dapat terhubung ke server. Periksa koneksi jaringan.',
        );
      default:
        return ApiException(
          message: error.message ?? _defaultMessageForStatus(statusCode),
          statusCode: statusCode,
        );
    }
  }

  static String _defaultMessageForStatus(int? statusCode) => switch (statusCode) {
    400 => 'Permintaan tidak valid.',
    401 => 'Sesi login telah berakhir. Silakan masuk kembali.',
    403 => 'Anda tidak memiliki izin untuk mengakses fitur ini.',
    404 => 'Data tidak ditemukan.',
    422 => 'Data yang dikirim tidak valid.',
    500 => 'Terjadi kesalahan pada server.',
    _ => 'Terjadi kesalahan yang tidak diketahui.',
  };

  @override
  String toString() => message;
}
