import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'services/settings_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize settings (fast, local)
  await settingsService.init();

  // AdMob is NOT initialized here any more. Awaiting MobileAds.initialize()
  // before runApp delayed the first frame and caused "Input dispatching timed
  // out (No focused window)" startup ANRs (Play Console, Galaxy A13).
  // See AdsService - started from DistanceScreen after the UI is up.

  // Orientation will be set per-device in the app widget

  // Edge-to-edge mode (Android 15+ requirement). System bars stay transparent;
  // icon brightness is the only thing we control directly here.
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarContrastEnforced: false,
    ),
  );

  runApp(const WhereIsKennyApp());
}
