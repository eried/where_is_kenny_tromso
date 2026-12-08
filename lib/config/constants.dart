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
/// iOS: create an iOS app in AdMob, then fill in [_iosBannerUnitId] AND set
/// GADApplicationIdentifier in ios/Runner/Info.plist. Until then iOS release
/// builds show no ads (null) and debug builds use Google's official test ads.
class AdConfig {
  static const String _androidBannerUnitId =
      'ca-app-pub-1987794856464100/5192066510';
  static const String? _iosBannerUnitId = null; // TODO(ios): real unit id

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
