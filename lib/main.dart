import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:forui/forui.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/app_dependencies.dart';
import 'firebase_options.dart';
import 'theme/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
    initializeDateFormatting('id_ID'),
  ]);
  final dependencies = AppDependencies();
  dependencies.authViewModel.restoreSession();
  runApp(Application(dependencies: dependencies));
}

class Application extends StatelessWidget {
  const Application({super.key, required this.dependencies});

  final AppDependencies dependencies;

  bool get _isTouchPlatform => switch (defaultTargetPlatform) {
    TargetPlatform.android ||
    TargetPlatform.iOS ||
    TargetPlatform.fuchsia => true,
    TargetPlatform.linux ||
    TargetPlatform.macOS ||
    TargetPlatform.windows => false,
  };

  @override
  Widget build(BuildContext context) {
    final light = buildLightTheme(touch: _isTouchPlatform);
    final dark = buildDarkTheme(touch: _isTouchPlatform);

    return MaterialApp.router(
      title: '58 POS',
      debugShowCheckedModeBanner: false,
      supportedLocales: FLocalizations.supportedLocales,
      localizationsDelegates: const [...FLocalizations.localizationsDelegates],
      theme: light.toApproximateMaterialTheme(),
      darkTheme: dark.toApproximateMaterialTheme(),
      builder: (context, child) => FTheme(
        data: Theme.brightnessOf(context) == .light ? light : dark,
        child: FToaster(child: FTooltipGroup(child: child!)),
      ),
      routerConfig: dependencies.appRouter.router,
    );
  }
}
