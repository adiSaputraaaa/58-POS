import 'package:dio/dio.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pos58/core/auth/rbac.dart';
import 'package:pos58/core/network/auth_interceptor.dart';
import 'package:pos58/core/storage/printer_storage_service.dart';
import 'package:pos58/core/storage/token_storage_service.dart';
import 'package:pos58/core/utils/utils.dart';
import 'package:pos58/data/models/produk_model.dart';
import 'package:pos58/data/repositories/auth_repository.dart';
import 'package:pos58/data/services/auth_api_service.dart';
import 'package:pos58/data/services/kasir_api_service.dart';
import 'package:pos58/theme/theme.dart';
import 'package:pos58/ui/features/auth/view_models/auth_view_model.dart';
import 'package:pos58/ui/features/auth/views/login_view.dart';
import 'package:pos58/ui/features/kasir/view_models/kasir_view_model.dart';

class _TestErrorHandler extends ErrorInterceptorHandler {
  @override
  void next(DioException err) {}
}

class _InMemoryTokenStorage implements TokenStorage {
  String? token;

  @override
  Future<void> saveToken(String value) async => token = value;

  @override
  Future<String?> readToken() async => token;

  @override
  Future<void> clearToken() async => token = null;
}

void main() {
  group('RbacEvaluator (6 Roles & 29 Permissions)', () {
    test('Owner has all 29 permissions automatically', () {
      const rbac = RbacEvaluator(roles: ['Owner'], permissions: []);
      expect(rbac.isOwner, isTrue);
      for (final perm in AppPermission.values) {
        expect(rbac.hasPermission(perm), isTrue);
      }
    });

    test('Non-owner role respects granular per-user permissions', () {
      const rbac = RbacEvaluator(
        roles: ['Sales'],
        permissions: ['menu_kasir', 'penjualan_sales'],
      );
      expect(rbac.isOwner, isFalse);
      expect(rbac.isSales, isTrue);
      expect(rbac.hasPermission(AppPermission.menuKasir), isTrue);
      expect(rbac.hasPermission(AppPermission.penjualanSales), isTrue);
      expect(rbac.hasPermission(AppPermission.kelolaUser), isFalse);
    });
  });

  group('AuthInterceptor (Sanctum Token)', () {
    test('attaches Bearer token from local storage', () async {
      final storage = _InMemoryTokenStorage()..token = 'sanctum-token-123';
      final interceptor = AuthInterceptor(tokenStorage: storage);
      final options = RequestOptions(path: '/user');
      final handler = RequestInterceptorHandler();

      await interceptor.onRequest(options, handler);

      expect(options.headers['Authorization'], 'Bearer sanctum-token-123');
      expect(options.headers['Accept'], 'application/json');
    });

    test('clears token and notifies on 401 Unauthorized', () async {
      final storage = _InMemoryTokenStorage()..token = 'expired-token';
      var unauthorizedCalled = false;
      final interceptor = AuthInterceptor(
        tokenStorage: storage,
        onUnauthorized: () => unauthorizedCalled = true,
      );

      final requestOptions = RequestOptions(path: '/user');
      final err = DioException(
        requestOptions: requestOptions,
        response: Response(requestOptions: requestOptions, statusCode: 401),
      );
      final handler = _TestErrorHandler();

      await interceptor.onError(err, handler);

      expect(storage.token, isNull);
      expect(unauthorizedCalled, isTrue);
    });
  });

  group('KasirViewModel Cart & Tiered Units', () {
    test('calculates tiered unit subtotal, global discount, and kembalian', () {
      final vm = KasirViewModel(apiService: KasirApiService(Dio()));
      const produk = ProdukModel(
        id: 1,
        nama: 'Beras 5kg',
        hargaBeli: 10000,
        hargaJual: 12000,
        satuanOptions: [
          SatuanOptionModel(
            kode: 'kecil',
            nama: 'Kg',
            konversiKeKecil: 1,
            hargaJual: 12000,
            hargaBeli: 10000,
          ),
          SatuanOptionModel(
            kode: 'besar',
            nama: 'Karung',
            konversiKeKecil: 25,
            hargaJual: 280000,
            hargaBeli: 250000,
          ),
        ],
      );

      vm.addToCart(produk);
      vm.updateCartQty(0, 1); // qty = 2 Kg -> 24,000
      expect(vm.totalHarga, 24000);

      vm.changeCartSatuan(0, produk.satuanOptions[1]); // 2 Karung -> 560,000
      expect(vm.totalHarga, 560000);

      vm.setTotalDiskon(10000); // totalBayar = 550,000
      expect(vm.totalBayar, 550000);

      vm.setPembayaran(600000);
      expect(vm.kembalian, 50000);
    });
  });

  group('ThermalPaperWidth (58mm & 80mm)', () {
    test('maps paper width codes to PaperSize.mm58 and PaperSize.mm80', () {
      expect(ThermalPaperWidth.fromCode('58'), ThermalPaperWidth.mm58);
      expect(ThermalPaperWidth.mm58.escPosPaperSize, PaperSize.mm58);
      expect(ThermalPaperWidth.fromCode('80'), ThermalPaperWidth.mm80);
      expect(ThermalPaperWidth.mm80.escPosPaperSize, PaperSize.mm80);
    });
  });

  testWidgets('LoginView renders Forui form and validates empty fields', (
    tester,
  ) async {
    final storage = _InMemoryTokenStorage();
    final authVm = AuthViewModel(
      authRepository: AuthRepository(
        apiService: AuthApiService(Dio()),
        tokenStorage: storage,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        supportedLocales: FLocalizations.supportedLocales,
        localizationsDelegates: const [...FLocalizations.localizationsDelegates],
        theme: lightTheme.toApproximateMaterialTheme(),
        builder: (context, child) => FTheme(
          data: lightTheme,
          child: FToaster(child: FTooltipGroup(child: child!)),
        ),
        home: LoginView(viewModel: authVm),
      ),
    );

    expect(find.text('58 POS'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);

    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Email atau nama pengguna wajib diisi.'), findsOneWidget);
  });

  group('Global Utils (AppNumberUtils, AppDateUtils, Input Mask)', () {
    test('ThousandsSeparatorInputFormatter formats 1000 to 1.000 and preserves cursor', () {
      const formatter = ThousandsSeparatorInputFormatter();

      final r1 = formatter.formatEditUpdate(
        const TextEditingValue(text: '100'),
        const TextEditingValue(
          text: '1000',
          selection: TextSelection.collapsed(offset: 4),
        ),
      );
      expect(r1.text, '1.000');
      expect(r1.selection.baseOffset, 5);

      final r2 = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(
          text: '001250000',
          selection: TextSelection.collapsed(offset: 9),
        ),
      );
      expect(r2.text, '1.250.000');
      expect(r2.selection.baseOffset, 9);
    });

    test('AppNumberUtils formats and parses Indonesian numbers cleanly', () {
      expect(AppNumberUtils.thousands(1000), '1.000');
      expect(AppNumberUtils.thousands(0, emptyIfZero: true), '');
      expect(AppNumberUtils.parseDouble('1.000'), 1000.0);
      expect(AppNumberUtils.parseDouble('Rp 25.500'), 25500.0);
      expect(AppNumberUtils.parseInt('1.250.000'), 1250000);
    });

    test('AppDateUtils formats API dates and ISO timestamps safely', () {
      final date = DateTime(2026, 12, 17, 8, 30);
      expect(AppDateUtils.toApiDate(date), '2026-12-17');
      expect(AppDateUtils.toApiDateNullable(null), isNull);
      expect(AppDateUtils.formatTime(date), '08:30');
      expect(AppDateUtils.formatDate(null), '-');
    });
  });
}
