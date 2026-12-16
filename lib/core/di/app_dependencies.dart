import '../../data/repositories/auth_repository.dart';
import '../../data/services/auth_api_service.dart';
import '../../data/services/kasir_api_service.dart';
import '../../data/services/konsumen_api_service.dart';
import '../../data/services/master_api_service.dart';
import '../../data/services/operasional_api_service.dart';
import '../../data/services/penjualan_api_service.dart';
import '../../data/services/produk_api_service.dart';
import '../../data/services/thermal_printer_service.dart';
import '../../ui/features/auth/view_models/auth_view_model.dart';
import '../../ui/features/kasir/view_models/kasir_view_model.dart';
import '../../ui/features/katalog/view_models/katalog_view_model.dart';
import '../../ui/features/penjualan/view_models/penjualan_view_model.dart';
import '../../ui/features/printer/view_models/printer_view_model.dart';
import '../../ui/features/produk/view_models/produk_view_model.dart';
import '../network/dio_client.dart';
import '../router/app_router.dart';
import '../storage/printer_storage_service.dart';
import '../storage/token_storage_service.dart';

class AppDependencies {
  AppDependencies({TokenStorage? tokenStorage}) {
    this.tokenStorage = tokenStorage ?? TokenStorageService();

    dioClient = DioClient(
      tokenStorage: this.tokenStorage,
      onUnauthorized: () => authViewModel.handleUnauthorized(),
    );

    final dio = dioClient.dio;

    authApiService = AuthApiService(dio);
    konsumenApiService = KonsumenApiService(dio);
    kasirApiService = KasirApiService(dio);
    penjualanApiService = PenjualanApiService(dio);
    produkApiService = ProdukApiService(dio);
    masterApiService = MasterApiService(dio);
    operasionalApiService = OperasionalApiService(dio);

    authRepository = AuthRepository(
      apiService: authApiService,
      tokenStorage: this.tokenStorage,
    );

    authViewModel = AuthViewModel(authRepository: authRepository);
    katalogViewModel = KatalogViewModel(apiService: konsumenApiService);
    kasirViewModel = KasirViewModel(apiService: kasirApiService);
    penjualanViewModel = PenjualanViewModel(apiService: penjualanApiService);
    produkViewModel = ProdukViewModel(apiService: produkApiService);
    printerStorage = PrinterStorageService();
    thermalPrinterService = ThermalPrinterService();
    printerViewModel = PrinterViewModel(
      printerService: thermalPrinterService,
      storage: printerStorage,
    )..loadSettings();

    appRouter = AppRouter(
      authViewModel: authViewModel,
      katalogViewModel: katalogViewModel,
      kasirViewModel: kasirViewModel,
      penjualanViewModel: penjualanViewModel,
      produkViewModel: produkViewModel,
      printerViewModel: printerViewModel,
      masterApiService: masterApiService,
      operasionalApiService: operasionalApiService,
    );
  }

  late final TokenStorage tokenStorage;
  late final PrinterSettingsStorage printerStorage;
  late final ThermalPrinterService thermalPrinterService;
  late final DioClient dioClient;

  late final AuthApiService authApiService;
  late final KonsumenApiService konsumenApiService;
  late final KasirApiService kasirApiService;
  late final PenjualanApiService penjualanApiService;
  late final ProdukApiService produkApiService;
  late final MasterApiService masterApiService;
  late final OperasionalApiService operasionalApiService;

  late final AuthRepository authRepository;

  late final AuthViewModel authViewModel;
  late final KatalogViewModel katalogViewModel;
  late final KasirViewModel kasirViewModel;
  late final PenjualanViewModel penjualanViewModel;
  late final ProdukViewModel produkViewModel;
  late final PrinterViewModel printerViewModel;

  late final AppRouter appRouter;
}
