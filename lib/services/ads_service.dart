import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// AdMob bootstrap following Google's recommended order:
///   1. Ask the User Messaging Platform (UMP) whether consent is needed
///      (GDPR in the EEA/UK - most of our users are in Norway/EU).
///   2. Show the consent form only if required.
///   3. Initialize the Mobile Ads SDK only once ads may be requested.
///
/// The consent form only appears if a GDPR message is published in
/// AdMob > Privacy & messaging. Without one, this is a no-op pass-through.
class AdsService {
  final Completer<bool> _ready = Completer<bool>();
  bool _started = false;

  /// Completes with true when ads can be requested, false otherwise.
  Future<bool> get ready => _ready.future;

  /// Safe to call multiple times; never throws and never blocks the UI.
  void init() {
    if (_started || kIsWeb) {
      if (kIsWeb && !_ready.isCompleted) _ready.complete(false);
      return;
    }
    _started = true;

    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () {
        ConsentForm.loadAndShowConsentFormIfRequired((FormError? error) {
          if (error != null) {
            debugPrint('Consent form error: ${error.errorCode} ${error.message}');
          }
          _initSdkIfAllowed();
        });
      },
      (FormError error) {
        // Network issue etc. Fall back to whatever consent was stored earlier.
        debugPrint('Consent info update failed: ${error.message}');
        _initSdkIfAllowed();
      },
    );

    // A consent decision may already be stored from a previous session:
    // start the SDK right away instead of waiting for the network round trip.
    _initSdkIfAllowed();
  }

  Future<void> _initSdkIfAllowed() async {
    if (_ready.isCompleted) return;
    try {
      if (await ConsentInformation.instance.canRequestAds()) {
        await MobileAds.instance.initialize();
        if (!_ready.isCompleted) _ready.complete(true);
      }
    } catch (e) {
      debugPrint('Ads init failed: $e');
    }
  }

  /// Whether a "Privacy settings" entry point must be offered (EEA users).
  Future<bool> isPrivacyOptionsRequired() async {
    if (kIsWeb) return false;
    try {
      return await ConsentInformation.instance
              .getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
    } catch (_) {
      return false;
    }
  }

  /// Lets the user review or change their ad consent choice.
  void showPrivacyOptions() {
    ConsentForm.showPrivacyOptionsForm((FormError? error) {
      if (error != null) debugPrint('Privacy options error: ${error.message}');
    });
  }
}

final adsService = AdsService();
