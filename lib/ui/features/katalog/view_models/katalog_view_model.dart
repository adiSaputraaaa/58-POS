import 'package:flutter/foundation.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../data/models/produk_model.dart';
import '../../../../data/services/konsumen_api_service.dart';

class KatalogViewModel extends ChangeNotifier {
  KatalogViewModel({required this._apiService});

  final KonsumenApiService _apiService;

  List<ProdukModel> _produks = const [];
  List<ProdukModel> get produks => _produks;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  bool _hasMore = false;
  bool get hasMore => _hasMore;

  int _currentPage = 1;
  String? _lastSearch;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadKatalog({String? search}) async {
    _lastSearch = search;
    _currentPage = 1;
    _hasMore = false;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.fetchKatalog(page: 1, search: search);
      _produks = res.items;
      _currentPage = res.currentPage;
      _hasMore = res.hasNextPage;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (_isLoading || _isLoadingMore || !_hasMore) {
      return;
    }
    _isLoadingMore = true;
    notifyListeners();

    try {
      final res = await _apiService.fetchKatalog(
        page: _currentPage + 1,
        search: _lastSearch,
      );
      _produks = [..._produks, ...res.items];
      _currentPage = res.currentPage;
      _hasMore = res.hasNextPage;
    } catch (_) {
      // Keep already loaded items if load-more fails
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }
}
