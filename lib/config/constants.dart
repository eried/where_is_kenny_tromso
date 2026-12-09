import 'package:flutter/foundation.dart';

/// Kenny's location in Tromsoe, Norway
class KennyLocation {
  static const double latitude = 69.705561;
  static const double longitude = 18.832721;
  static const double altitude = 488.8; // meters

  KennyLocation._();
}

/// AdMob configuration per platform.
///
/// Release builds use the real units below; debug builds use Google's official
/// test ads. Both platforms use AdMob publisher 2419999212596356; the app ids
/// are in android/app/src/main/AndroidManifest.xml (APPLICATION_ID) and
/// ios/Runner/Info.plist (GADApplicationIdentifier).
class AdConfig {
  static const String _androidBannerUnitId =
      'ca-app-pub-2419999212596356/6350380680';
  static const String _iosBannerUnitId =
      'ca-app-pub-2419999212596356/6540410386';

  // Google's public test units - safe to tap during development.
  static const String _androidTestBanner =
      'ca-app-pub-3940256099942544/6300978111';
  static const String _iosTestBanner = 'ca-app-pub-3940256099942544/2934735716';

  static String? get bannerUnitId {
    if (kIsWeb) return null;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return !kReleaseMode ? _androidTestBanner : _androidBannerUnitId;
      case TargetPlatform.iOS:
        return !kReleaseMode ? _iosTestBanner : _iosBannerUnitId;
      default:
        return null;
    }
  }

  AdConfig._();
}

/// App configuration
class AppConfig {
  static const String appName = 'Where Is Kenny?';
  static const String appVersion = '1.1.0';

  /// Same URL as the Play listing / App Store Connect. Served from the public
  /// GitHub repo, so the repo must stay public (or move this to GitHub Pages).
  static const String privacyPolicyUrl =
      'https://github.com/eried/where_is_kenny_tromso/blob/main/privacy_policy.md';

  /// Distance thresholds for color coding (in meters)
  static const double closeDistance = 100;
  static const double mediumDistance = 1000;
  static const double farDistance = 10000;

  /// Beep settings
  static const double minBeepInterval = 0.1; // seconds at closest
  static const double maxBeepInterval = 2.0; // seconds at farthest
  static const double beepDistanceRange = 1000; // meters for full pitch range

  AppConfig._();
}
