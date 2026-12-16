import 'package:flutter/foundation.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../data/models/master_models.dart';
import '../../../../data/models/pelanggan_model.dart';
import '../../../../data/models/penjualan_model.dart';
import '../../../../data/models/produk_model.dart';
import '../../../../data/services/kasir_api_service.dart';

class CartItem {
  const CartItem({
    required this.produk,
    required this.satuanKode,
    required this.satuanNama,
    required this.hargaSatuan,
    required this.konversiKeKecil,
    required this.qty,
    this.diskonItem = 0,
  });

  final ProdukModel produk;
  final String satuanKode;
  final String satuanNama;
  final double hargaSatuan;
  final int konversiKeKecil;
  final int qty;
  final double diskonItem;

  double get subtotal => (hargaSatuan * qty) - (diskonItem * qty);
  double get totalQtyKecil => (qty * konversiKeKecil).toDouble();

  CartItem copyWith({
    String? satuanKode,
    String? satuanNama,
    double? hargaSatuan,
    int? konversiKeKecil,
    int? qty,
    double? diskonItem,
  }) => CartItem(
    produk: produk,
    satuanKode: satuanKode ?? this.satuanKode,
    satuanNama: satuanNama ?? this.satuanNama,
    hargaSatuan: hargaSatuan ?? this.hargaSatuan,
    konversiKeKecil: konversiKeKecil ?? this.konversiKeKecil,
    qty: qty ?? this.qty,
    diskonItem: diskonItem ?? this.diskonItem,
  );
}

class KasirViewModel extends ChangeNotifier {
  KasirViewModel({required this._apiService});

  final KasirApiService _apiService;

  List<ProdukModel> _products = const [];
  List<ProdukModel> get products => _products;

  List<PelangganModel> _customers = const [];
  List<PelangganModel> get customers => _customers;

  List<KendaraanModel> _kendaraans = const [];
  List<KendaraanModel> get kendaraans => _kendaraans;

  List<CabangModel> _cabangs = const [];
  List<CabangModel> get cabangs => _cabangs;

  List<GudangModel> _gudangs = const [];
  List<GudangModel> get gudangs => _gudangs;

  final List<CartItem> _cart = [];
  List<CartItem> get cart => List.unmodifiable(_cart);

  String _tipeTransaksi = 'kasir';
  String get tipeTransaksi => _tipeTransaksi;

  int? _selectedCabangId;
  int? get selectedCabangId => _selectedCabangId;

  int? _selectedGudangId;
  int? get selectedGudangId => _selectedGudangId;

  PelangganModel? _selectedCustomer;
  PelangganModel? get selectedCustomer => _selectedCustomer;

  KendaraanModel? _selectedKendaraan;
  KendaraanModel? get selectedKendaraan => _selectedKendaraan;

  String _metodePembayaran = 'tunai';
  String get metodePembayaran => _metodePembayaran;

  double _totalDiskon = 0;
  double get totalDiskon => _totalDiskon;

  double _pembayaran = 0;
  double get pembayaran => _pembayaran;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingMoreProducts = false;
  bool get isLoadingMoreProducts => _isLoadingMoreProducts;

  bool _hasMoreProducts = false;
  bool get hasMoreProducts => _hasMoreProducts;

  int _productsPage = 1;
  String? _lastSearch;

  bool _isCheckingOut = false;
  bool get isCheckingOut => _isCheckingOut;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  PenjualanModel? _lastTransaction;
  PenjualanModel? get lastTransaction => _lastTransaction;

  int get totalItemsCount => _cart.fold(0, (sum, item) => sum + item.qty);

  double get totalHarga =>
      _cart.fold(0.0, (sum, item) => sum + item.subtotal);

  double get totalBayar => (totalHarga - _totalDiskon).clamp(0.0, double.infinity);

  double get kembalian => (_pembayaran - totalBayar).clamp(0.0, double.infinity);

  Future<void> initialize({
    required bool isOwner,
    required bool isSalesUser,
    int? userCabangId,
    int? userGudangId,
  }) async {
    _tipeTransaksi = isSalesUser ? 'sales' : 'kasir';
    _selectedCabangId = userCabangId;
    _selectedGudangId = userGudangId;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (isOwner) {
        final locs = await _apiService.getLocations();
        _cabangs = locs.cabangs;
        _gudangs = locs.gudangs;
        if (_selectedCabangId == null &&
            _selectedGudangId == null &&
            _cabangs.isNotEmpty) {
          _selectedCabangId = _cabangs.first.id;
        }
      }
      final results = await Future.wait([
        _apiService.getProducts(
          page: 1,
          cabangId: _selectedCabangId,
          gudangId: _selectedGudangId,
        ),
        _apiService.getCustomers(),
        _apiService.getKendaraans(),
      ]);
      final pagedProducts = results[0] as PaginatedResponse<ProdukModel>;
      _products = pagedProducts.items;
      _productsPage = pagedProducts.currentPage;
      _hasMoreProducts = pagedProducts.hasNextPage;
      _lastSearch = null;
      _customers = results[1] as List<PelangganModel>;
      _kendaraans = results[2] as List<KendaraanModel>;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadProducts({String? search}) async {
    _lastSearch = search;
    _productsPage = 1;
    _hasMoreProducts = false;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getProducts(
        page: 1,
        search: search,
        cabangId: _selectedCabangId,
        gudangId: _selectedGudangId,
      );
      _products = res.items;
      _productsPage = res.currentPage;
      _hasMoreProducts = res.hasNextPage;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreProducts() async {
    if (_isLoading || _isLoadingMoreProducts || !_hasMoreProducts) {
      return;
    }
    _isLoadingMoreProducts = true;
    notifyListeners();

    try {
      final res = await _apiService.getProducts(
        page: _productsPage + 1,
        search: _lastSearch,
        cabangId: _selectedCabangId,
        gudangId: _selectedGudangId,
      );
      _products = [..._products, ...res.items];
      _productsPage = res.currentPage;
      _hasMoreProducts = res.hasNextPage;
    } catch (_) {
      // Keep already loaded products if load-more fails
    } finally {
      _isLoadingMoreProducts = false;
      notifyListeners();
    }
  }

  void setTipeTransaksi(String tipe) {
    _tipeTransaksi = tipe;
    notifyListeners();
  }

  Future<void> selectCabang(int cabangId) async {
    _selectedCabangId = cabangId;
    _selectedGudangId = null;
    _cart.clear();
    notifyListeners();
    await loadProducts();
  }

  Future<void> selectGudang(int gudangId) async {
    _selectedGudangId = gudangId;
    _selectedCabangId = null;
    _cart.clear();
    notifyListeners();
    await loadProducts();
  }

  void selectCustomer(PelangganModel? customer) {
    _selectedCustomer = customer;
    notifyListeners();
  }

  void selectKendaraan(KendaraanModel? kendaraan) {
    _selectedKendaraan = kendaraan;
    notifyListeners();
  }

  void setMetodePembayaran(String metode) {
    _metodePembayaran = metode;
    notifyListeners();
  }

  void setTotalDiskon(double diskon) {
    _totalDiskon = diskon < 0 ? 0 : diskon;
    notifyListeners();
  }

  void setPembayaran(double amount) {
    final next = amount < 0 ? 0.0 : amount;
    if (_pembayaran == next) {
      return;
    }
    _pembayaran = next;
    notifyListeners();
  }

  void addToCart(ProdukModel produk) {
    final defaultOption = produk.satuanOptions.isNotEmpty
        ? produk.satuanOptions.first
        : SatuanOptionModel(
            kode: 'kecil',
            nama: produk.namaSatuanKecil ?? 'Pcs',
            konversiKeKecil: 1,
            hargaJual: produk.hargaJual,
            hargaBeli: produk.hargaBeli,
          );

    final index = _cart.indexWhere(
      (item) =>
          item.produk.id == produk.id && item.satuanKode == defaultOption.kode,
    );

    if (index >= 0) {
      final existing = _cart[index];
      _cart[index] = existing.copyWith(qty: existing.qty + 1);
    } else {
      _cart.add(
        CartItem(
          produk: produk,
          satuanKode: defaultOption.kode,
          satuanNama: defaultOption.nama,
          hargaSatuan: defaultOption.hargaJual,
          konversiKeKecil: defaultOption.konversiKeKecil,
          qty: 1,
        ),
      );
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    if (index < 0 || index >= _cart.length) {
      return;
    }
    _cart.removeAt(index);
    notifyListeners();
  }

  void updateCartQty(int index, int delta) {
    if (index < 0 || index >= _cart.length) {
      return;
    }
    final nextQty = _cart[index].qty + delta;
    if (nextQty <= 0) {
      _cart.removeAt(index);
    } else {
      _cart[index] = _cart[index].copyWith(qty: nextQty);
    }
    notifyListeners();
  }

  void changeCartSatuan(int index, SatuanOptionModel option) {
    if (index < 0 || index >= _cart.length) {
      return;
    }
    _cart[index] = _cart[index].copyWith(
      satuanKode: option.kode,
      satuanNama: option.nama,
      hargaSatuan: option.hargaJual,
      konversiKeKecil: option.konversiKeKecil,
    );
    notifyListeners();
  }

  void updateCartItemDiskon(int index, double diskon) {
    if (index < 0 || index >= _cart.length) {
      return;
    }
    _cart[index] = _cart[index].copyWith(diskonItem: diskon < 0 ? 0 : diskon);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    _totalDiskon = 0;
    _pembayaran = 0;
    notifyListeners();
  }

  Future<PelangganModel?> quickAddCustomer({
    required String nama,
    String? nomorHp,
    String? alamat,
  }) async {
    try {
      final created = await _apiService.storeCustomer(
        nama: nama,
        nomorHp: nomorHp,
        alamat: alamat,
      );
      _customers = [..._customers, created];
      _selectedCustomer = created;
      notifyListeners();
      return created;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return null;
    }
  }

  Future<PenjualanModel?> checkout({String? catatan}) async {
    if (_cart.isEmpty) {
      _errorMessage = 'Keranjang belanja masih kosong.';
      notifyListeners();
      return null;
    }

    _isCheckingOut = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final payload = <String, dynamic>{
        'tipe': _tipeTransaksi,
        if (_selectedCabangId != null) 'cabang_id': _selectedCabangId,
        if (_selectedGudangId != null) 'gudang_id': _selectedGudangId,
        if (_selectedCustomer != null) 'pelanggan_id': _selectedCustomer!.id,
        if (_tipeTransaksi == 'sales' && _selectedKendaraan != null)
          'kendaraan_id': _selectedKendaraan!.id,
        'pembayaran': _pembayaran,
        'total_diskon': _totalDiskon,
        'metode_pembayaran': _metodePembayaran,
        if (catatan != null && catatan.trim().isNotEmpty)
          'catatan': catatan.trim(),
        'cart': _cart
            .map(
              (item) => {
                'id': item.produk.id,
                'qty': item.qty,
                'satuan': item.satuanKode,
                'diskon_item': item.diskonItem,
              },
            )
            .toList(),
      };

      final transaksi = await _apiService.checkout(payload);
      _lastTransaction = transaksi;
      _cart.clear();
      _totalDiskon = 0;
      _pembayaran = 0;
      _selectedCustomer = null;
      await loadProducts();
      return transaksi;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      return null;
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    } finally {
      _isCheckingOut = false;
      notifyListeners();
    }
  }
}
