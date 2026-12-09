import Flutter
import GoogleMobileAds
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Location is only for the distance to Kenny; don't let the ads SDK (13.12+)
    // collect coarse location from that permission. Keeps App Privacy simple.
    // The Flutter plugin doesn't expose this flag, so it is set here, before
    // Dart calls MobileAds.initialize().
    MobileAds.shared.requestConfiguration.coarseLocationCollectionEnabled = false
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
