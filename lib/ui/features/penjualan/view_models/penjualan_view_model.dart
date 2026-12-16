import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../data/models/master_models.dart';
import '../../../../data/models/pelanggan_model.dart';
import '../../../../data/models/penjualan_model.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/penjualan_api_service.dart';

class PenjualanViewModel extends ChangeNotifier {
  PenjualanViewModel({required this._apiService});

  final PenjualanApiService _apiService;
  static final DateFormat _apiDateFormat = DateFormat('yyyy-MM-dd');

  List<PenjualanModel> _items = const [];
  List<PenjualanModel> get items => _items;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  bool _hasMore = false;
  bool get hasMore => _hasMore;

  int _currentPage = 1;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Filter options loaded from backend
  List<CabangModel> _cabangs = const [];
  List<CabangModel> get cabangs => _cabangs;

  List<GudangModel> _gudangs = const [];
  List<GudangModel> get gudangs => _gudangs;

  List<KendaraanModel> _kendaraans = const [];
  List<KendaraanModel> get kendaraans => _kendaraans;

  List<UserModel> _salesUsers = const [];
  List<UserModel> get salesUsers => _salesUsers;

  bool _optionsLoaded = false;

  // Active filters matching Filament PenjualansTable & PenjualanSalesTable
  String _search = '';
  String get search => _search;

  String? _tipeFilter;
  String? get tipeFilter => _tipeFilter;

  String? _statusPembayaran;
  String? get statusPembayaran => _statusPembayaran;

  String? _statusVerifikasi;
  String? get statusVerifikasi => _statusVerifikasi;

  String? _metodePembayaran;
  String? get metodePembayaran => _metodePembayaran;

  int? _cabangId;
  int? get cabangId => _cabangId;

  int? _gudangId;
  int? get gudangId => _gudangId;

  int? _kendaraanId;
  int? get kendaraanId => _kendaraanId;

  int? _salesUserId;
  int? get salesUserId => _salesUserId;

  DateTime? _startDate;
  DateTime? get startDate => _startDate;

  DateTime? _endDate;
  DateTime? get endDate => _endDate;

  int get activeFilterCount {
    var count = 0;
    if (_statusPembayaran != null) count++;
    if (_statusVerifikasi != null) count++;
    if (_metodePembayaran != null) count++;
    if (_cabangId != null) count++;
    if (_gudangId != null) count++;
    if (_kendaraanId != null) count++;
    if (_salesUserId != null) count++;
    if (_startDate != null) count++;
    if (_endDate != null) count++;
    return count;
  }

  Future<void> loadFilterOptions({bool force = false}) async {
    if (_optionsLoaded && !force) {
      return;
    }
    try {
      final options = await _apiService.fetchFilterOptions();
      _cabangs = options.cabangs;
      _gudangs = options.gudangs;
      _kendaraans = options.kendaraans;
      _salesUsers = options.salesUsers;
      _optionsLoaded = true;
      notifyListeners();
    } catch (_) {
      // Silently ignore if user lacks access to some filter options
    }
  }

  Future<void> load({
    String? search,
    String? tipe,
    bool updateTipe = false,
  }) async {
    if (search != null) {
      _search = search;
    }
    if (updateTipe) {
      _tipeFilter = tipe;
      if (_tipeFilter == 'kasir') {
        _statusVerifikasi = null;
        _kendaraanId = null;
        _salesUserId = null;
      }
    }

    _currentPage = 1;
    _hasMore = false;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.fetchAll(
        page: 1,
        search: _search,
        tipe: _tipeFilter,
        status: _statusPembayaran,
        metode: _metodePembayaran,
        statusVerifikasi: _statusVerifikasi,
        cabangId: _cabangId,
        gudangId: _gudangId,
        kendaraanId: _kendaraanId,
        userId: _salesUserId,
        startDate: _startDate != null
            ? _apiDateFormat.format(_startDate!)
            : null,
        endDate: _endDate != null ? _apiDateFormat.format(_endDate!) : null,
      );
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
        search: _search,
        tipe: _tipeFilter,
        status: _statusPembayaran,
        metode: _metodePembayaran,
        statusVerifikasi: _statusVerifikasi,
        cabangId: _cabangId,
        gudangId: _gudangId,
        kendaraanId: _kendaraanId,
        userId: _salesUserId,
        startDate: _startDate != null
            ? _apiDateFormat.format(_startDate!)
            : null,
        endDate: _endDate != null ? _apiDateFormat.format(_endDate!) : null,
      );
      _items = [..._items, ...res.items];
      _currentPage = res.currentPage;
      _hasMore = res.hasNextPage;
    } catch (_) {
      // Keep already loaded transactions if load-more fails
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> applyFilters({
    String? statusPembayaran,
    String? statusVerifikasi,
    String? metodePembayaran,
    int? cabangId,
    int? gudangId,
    int? kendaraanId,
    int? salesUserId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    _statusPembayaran = statusPembayaran;
    _statusVerifikasi = statusVerifikasi;
    _metodePembayaran = metodePembayaran;
    _cabangId = cabangId;
    _gudangId = gudangId;
    _kendaraanId = kendaraanId;
    _salesUserId = salesUserId;
    _startDate = startDate;
    _endDate = endDate;
    await load();
  }

  Future<void> resetFilters() async {
    _statusPembayaran = null;
    _statusVerifikasi = null;
    _metodePembayaran = null;
    _cabangId = null;
    _gudangId = null;
    _kendaraanId = null;
    _salesUserId = null;
    _startDate = null;
    _endDate = null;
    await load();
  }

  Future<bool> updateStatusPembayaran(int id, String statusPembayaran) async {
    try {
      await _apiService.updateStatusPembayaran(
        id,
        statusPembayaran: statusPembayaran,
      );
      await load();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifikasi(int id) async {
    try {
      await _apiService.verifikasi(id);
      await load();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> delete(int id) async {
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
