/// 6 Spatie roles matching Laravel's RoleSeeder.php.
enum AppRole {
  owner('Owner'),
  kasir('Kasir'),
  sales('Sales'),
  admin('Admin'),
  pelanggan('Pelanggan'),
  driver('Driver');

  const AppRole(this.value);

  final String value;

  static AppRole? fromString(String? raw) {
    if (raw == null) {
      return null;
    }
    final normalized = raw.trim().toLowerCase();
    for (final role in values) {
      if (role.value.toLowerCase() == normalized) {
        return role;
      }
    }
    return null;
  }
}

/// 29 granular Spatie permissions matching Laravel's RoleSeeder.php.
enum AppPermission {
  // Transaksi & Penjualan
  menuKasir('menu_kasir', 'Menu Kasir (POS)'),
  penjualanKasir('penjualan_kasir', 'Riwayat Penjualan Kasir'),
  penjualanSales('penjualan_sales', 'Riwayat Penjualan Sales'),
  pelanggan('pelanggan', 'Kelola Data Pelanggan'),
  editPenjualan('edit_penjualan', 'Edit Data Penjualan'),
  deletePenjualan('delete_penjualan', 'Hapus Data Penjualan'),

  // Manajemen Produk
  katalogProduk('katalog_produk', 'Katalog Produk'),
  kelolaSatuan('kelola_satuan', 'Kelola Satuan'),

  // Manajemen Stok
  kirimBarang('kirim_barang', 'Kirim Barang'),
  terimaBarang('terima_barang', 'Terima Barang'),
  mutasiStok('mutasi_stok', 'Mutasi Stok'),
  stokOpnameCabang('stok_opname_cabang', 'Stok Opname Cabang'),
  stokOpnameGudang('stok_opname_gudang', 'Stok Opname Gudang'),
  barangExpiredRusak('barang_expired_rusak', 'Barang Expired & Rusak'),

  // Pengadaan & Supplier
  supplier('supplier', 'Kelola Supplier'),
  restock('restock', 'Restock Barang'),

  // Laporan & Rekapan
  analisis('analisis', 'Analisis & Laporan'),
  analisisLabaRugi('analisis_laba_rugi', 'Analisis Laba Rugi'),
  rekapanPenjualanCabang('rekapan_penjualan_cabang', 'Rekapan Penjualan Cabang'),
  rekapanPenjualanGudang('rekapan_penjualan_gudang', 'Rekapan Penjualan Gudang'),
  rekapanPenjualanSales('rekapan_penjualan_sales', 'Rekapan Penjualan Sales'),
  petaLokasiGps('peta_lokasi_gps', 'Peta Lokasi Sales (GPS)'),

  // Manajemen Driver & Kendaraan
  kelolaKendaraan('kelola_kendaraan', 'Kelola Data Kendaraan'),
  dataKirimanDriver('data_kiriman_driver', 'Data Kiriman Driver'),

  // Pengaturan Sistem & Master Lokasi
  masterCabang('master_cabang', 'Master Cabang'),
  masterGudang('master_gudang', 'Master Gudang'),
  kelolaUser('kelola_user', 'Kelola Akun User'),
  versiApk('versi_apk', 'Versi APK');

  const AppPermission(this.value, this.label);

  final String value;
  final String label;

  static AppPermission? fromString(String? raw) {
    if (raw == null) {
      return null;
    }
    for (final permission in values) {
      if (permission.value == raw) {
        return permission;
      }
    }
    return null;
  }
}

/// Evaluates role and permission access consistently with Laravel Spatie RBAC.
class RbacEvaluator {
  const RbacEvaluator({
    required this.roles,
    required this.permissions,
  });

  final List<String> roles;
  final List<String> permissions;

  bool get isOwner => hasRole(AppRole.owner);
  bool get isKasir => hasRole(AppRole.kasir);
  bool get isSales => hasRole(AppRole.sales);
  bool get isAdmin => hasRole(AppRole.admin);
  bool get isPelanggan => hasRole(AppRole.pelanggan);
  bool get isDriver => hasRole(AppRole.driver);

  bool hasRole(AppRole role) => roles.any(
    (r) => r.trim().toLowerCase() == role.value.toLowerCase(),
  );

  bool hasAnyRole(Iterable<AppRole> allowedRoles) =>
      allowedRoles.any(hasRole);

  bool hasPermission(AppPermission permission) {
    if (isOwner) {
      return true;
    }
    return permissions.contains(permission.value);
  }

  bool hasAnyPermission(Iterable<AppPermission> allowedPermissions) {
    if (isOwner) {
      return true;
    }
    return allowedPermissions.any((p) => permissions.contains(p.value));
  }

  /// Checks whether user can access POS Kasir/Sales.
  bool get canAccessKasir =>
      isOwner || isKasir || isSales || hasPermission(AppPermission.menuKasir);

  /// Checks whether user can access Sales History.
  bool get canAccessPenjualan =>
      isOwner ||
      isKasir ||
      isSales ||
      hasAnyPermission([
        AppPermission.penjualanKasir,
        AppPermission.penjualanSales,
      ]);

  /// Checks whether user can manage or view Products.
  bool get canAccessProduk =>
      isOwner ||
      isKasir ||
      isAdmin ||
      isSales ||
      hasPermission(AppPermission.katalogProduk);

  bool get canManageProduk =>
      isOwner || isAdmin || hasPermission(AppPermission.katalogProduk);
}
