import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';

import '../../data/services/master_api_service.dart';
import '../../data/services/operasional_api_service.dart';
import '../../ui/core/app_shell.dart';
import '../../ui/features/auth/view_models/auth_view_model.dart';
import '../../ui/features/auth/views/login_view.dart';
import '../../ui/features/kasir/view_models/kasir_view_model.dart';
import '../../ui/features/kasir/views/kasir_pembayaran_view.dart';
import '../../ui/features/kasir/views/kasir_pos_view.dart';
import '../../ui/features/katalog/view_models/katalog_view_model.dart';
import '../../ui/features/katalog/views/katalog_view.dart';
import '../../ui/features/master/views/master_crud_views.dart';
import '../../ui/features/penjualan/view_models/penjualan_view_model.dart';
import '../../ui/features/penjualan/views/penjualan_list_view.dart';
import '../../ui/features/printer/view_models/printer_view_model.dart';
import '../../ui/features/printer/views/printer_settings_view.dart';
import '../../ui/features/produk/view_models/produk_view_model.dart';
import '../../ui/features/produk/views/produk_list_view.dart';
import '../../ui/features/profile/views/profile_view.dart';
import '../../ui/features/stok/views/stok_operasional_views.dart';
import '../../ui/features/users/views/user_list_view.dart';
import 'app_routes.dart';
import 'route_observer.dart';

class AppRouter {
  AppRouter({
    required this.authViewModel,
    required this.katalogViewModel,
    required this.kasirViewModel,
    required this.penjualanViewModel,
    required this.produkViewModel,
    required this.printerViewModel,
    required this.masterApiService,
    required this.operasionalApiService,
  }) {
    router = GoRouter(
      initialLocation: AppRoutes.splash,
      refreshListenable: authViewModel,
      observers: [appRouteObserver],
      redirect: _handleRedirect,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => FScaffold(
            child: Center(
              child: Column(
                mainAxisSize: .min,
                spacing: 14,
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 96,
                    width: 96,
                    fit: BoxFit.contain,
                  ),
                  Text(
                    '58 POS',
                    style: context.theme.typography.display.xl.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.theme.colors.foreground,
                    ),
                  ),
                  const FCircularProgress(),
                ],
              ),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => LoginView(viewModel: authViewModel),
        ),
        GoRoute(
          path: AppRoutes.katalog,
          builder: (context, state) => KatalogView(
            viewModel: katalogViewModel,
            showBackButton: true,
          ),
        ),
        GoRoute(
          path: AppRoutes.kasirPembayaran,
          builder: (context, state) =>
              KasirPembayaranView(viewModel: kasirViewModel),
        ),
        ShellRoute(
          builder: (context, state, child) => AppShell(
            currentLocation: state.matchedLocation,
            authViewModel: authViewModel,
            child: child,
          ),
          routes: [
            GoRoute(
              path: AppRoutes.kasir,
              builder: (context, state) => KasirPosView(
                viewModel: kasirViewModel,
                authViewModel: authViewModel,
              ),
            ),
            GoRoute(
              path: AppRoutes.penjualan,
              builder: (context, state) => PenjualanListView(
                viewModel: penjualanViewModel,
                authViewModel: authViewModel,
                printerViewModel: printerViewModel,
              ),
            ),
            GoRoute(
              path: AppRoutes.produk,
              builder: (context, state) => ProdukListView(
                viewModel: produkViewModel,
                authViewModel: authViewModel,
              ),
            ),
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) =>
                  ProfileView(authViewModel: authViewModel),
            ),
            GoRoute(
              path: AppRoutes.pelanggans,
              builder: (context, state) =>
                  PelangganListView(apiService: masterApiService),
            ),
            GoRoute(
              path: AppRoutes.suppliers,
              builder: (context, state) =>
                  SupplierListView(apiService: masterApiService),
            ),
            GoRoute(
              path: AppRoutes.restocks,
              builder: (context, state) =>
                  RestockListView(apiService: masterApiService),
            ),
            GoRoute(
              path: AppRoutes.cabangs,
              builder: (context, state) => LokasiMasterView(
                key: const ValueKey('cabangs'),
                apiService: masterApiService,
                isGudang: false,
              ),
            ),
            GoRoute(
              path: AppRoutes.gudangs,
              builder: (context, state) => LokasiMasterView(
                key: const ValueKey('gudangs'),
                apiService: masterApiService,
                isGudang: true,
              ),
            ),
            GoRoute(
              path: AppRoutes.mutasiStok,
              builder: (context, state) =>
                  MutasiStokListView(apiService: operasionalApiService),
            ),
            GoRoute(
              path: AppRoutes.kirimanDriver,
              builder: (context, state) =>
                  KirimanDriverView(apiService: operasionalApiService),
            ),
            GoRoute(
              path: AppRoutes.laporan,
              builder: (context, state) =>
                  LaporanView(apiService: operasionalApiService),
            ),
            GoRoute(
              path: AppRoutes.users,
              builder: (context, state) =>
                  UserListView(apiService: masterApiService),
            ),
            GoRoute(
              path: AppRoutes.printerSettings,
              builder: (context, state) =>
                  PrinterSettingsView(viewModel: printerViewModel),
            ),
          ],
        ),
      ],
    );
  }

  final AuthViewModel authViewModel;
  final KatalogViewModel katalogViewModel;
  final KasirViewModel kasirViewModel;
  final PenjualanViewModel penjualanViewModel;
  final ProdukViewModel produkViewModel;
  final PrinterViewModel printerViewModel;
  final MasterApiService masterApiService;
  final OperasionalApiService operasionalApiService;

  late final GoRouter router;

  String? _handleRedirect(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;

    if (authViewModel.isInitializing) {
      return location == AppRoutes.splash ? null : AppRoutes.splash;
    }

    final isLoggedIn = authViewModel.isAuthenticated;

    // Allow public access to Katalog Konsumen even when unauthenticated.
    if (!isLoggedIn) {
      if (location == AppRoutes.login || location == AppRoutes.katalog) {
        return null;
      }
      return AppRoutes.login;
    }

    if (location == AppRoutes.splash || location == AppRoutes.login) {
      final rbac = authViewModel.rbac;
      if (rbac.canAccessKasir) {
        return AppRoutes.kasir;
      }
      if (rbac.canAccessProduk) {
        return AppRoutes.produk;
      }
      return AppRoutes.profile;
    }

    return null;
  }
}
