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

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadKatalog({String? search}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _produks = await _apiService.fetchKatalog(search: search);
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
