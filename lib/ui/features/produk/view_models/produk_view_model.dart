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

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> load({String? search}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.fetchAll(search: search);
      _items = res.items;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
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
