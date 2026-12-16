import 'package:flutter/foundation.dart';

class ApiConfig {
  const ApiConfig._();

  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

  static const String devBaseUrl = 'http://192.168.101.6:8000/api';
  static const String prodBaseUrl = 'https://sembako.58grup.com/api';

  /// Automatically resolves backend URL:
  /// - Uses `--dart-define=API_BASE_URL=...` if explicitly provided.
  /// - Uses local Wi-Fi dev server (`192.168.101.5:8000`) in debug mode.
  /// - Uses production (`https://sembako.58grup.com/api`) in release/profile builds.
  static String get baseUrl {
    if (_envBaseUrl.isNotEmpty) {
      return _envBaseUrl;
    }
    if (kDebugMode) {
      return devBaseUrl;
    }
    return prodBaseUrl;
  }

  /// Backend origin without trailing `/api` (e.g. `http://192.168.101.5:8000`).
  static String get originUrl {
    final uri = Uri.parse(baseUrl);
    final port = uri.hasPort ? ':${uri.port}' : '';
    return '${uri.scheme}://${uri.host}$port';
  }

  /// Resolves a product image URL safely across both local Wi-Fi dev and production.
  ///
  /// Handles relative `gambar` paths (`produk/abc.jpg`), `/storage/...` paths,
  /// and rewrites `localhost`/`127.0.0.1` URLs to the active [originUrl].
  static String? resolveImageUrl({String? gambarUrl, String? gambar}) {
    final rawUrl = gambarUrl?.trim();
    if (rawUrl != null && rawUrl.isNotEmpty) {
      final parsed = Uri.tryParse(rawUrl);
      if (parsed != null && parsed.hasScheme) {
        if (parsed.host == 'localhost' || parsed.host == '127.0.0.1') {
          return '$originUrl${parsed.path}';
        }
        return rawUrl;
      }
      if (rawUrl.startsWith('/')) {
        return '$originUrl$rawUrl';
      }
      return '$originUrl/$rawUrl';
    }

    final rel = gambar?.trim();
    if (rel != null && rel.isNotEmpty) {
      if (rel.startsWith('http://') || rel.startsWith('https://')) {
        return rel;
      }
      final cleaned = rel.startsWith('/') ? rel.substring(1) : rel;
      if (cleaned.startsWith('storage/')) {
        return '$originUrl/$cleaned';
      }
      return '$originUrl/storage/$cleaned';
    }

    return null;
  }

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 20);
}
