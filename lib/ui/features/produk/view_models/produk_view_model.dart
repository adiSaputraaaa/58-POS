import 'package:flutter/foundation.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../data/models/produk_model.dart';
import '../../../../data/services/produk_api_service.dart';

class ProdukViewModel extends ChangeNotifier {
  ProdukViewModel({required this._apiService});

  final ProdukApiService _apiService;

  List<ProdukModel> _items = const [];
  List<ProdukModel> get items => _items;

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

  Future<void> load({String? search}) async {
    _lastSearch = search;
    _currentPage = 1;
    _hasMore = false;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.fetchAll(page: 1, search: search);
      _items = res.items;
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
      final res = await _apiService.fetchAll(
        page: _currentPage + 1,
        search: _lastSearch,
      );
      _items = [..._items, ...res.items];
      _currentPage = res.currentPage;
      _hasMore = res.hasNextPage;
    } catch (_) {
      // Keep already loaded items if load-more fails
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<bool> saveProduk({
    int? id,
    required Map<String, dynamic> payload,
  }) async {
    try {
      if (id == null) {
        await _apiService.create(payload);
      } else {
        await _apiService.update(id, payload);
      }
      await load();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteProduk(int id) async {
    try {
      await _apiService.delete(id);
      _items = _items.where((e) => e.id != id).toList();
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }
}
