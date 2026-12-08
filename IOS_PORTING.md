# iOS port & TestFlight handoff — Where Is Kenny

Prepared on Windows (2026-12-08). Everything below the "Mac steps" line has to happen on a Mac.
Android package / iOS bundle ID: **`com.eried.whereiskenny`** · version **1.0.1 (build 20)**

---

## What's already done (on Windows)

| Area | State |
|---|---|
| Flutter | 3.50.2 stable, Dart 3.14.2. Use the **same version** on the Mac (`flutter --version`). |
| Dependencies | All on latest majors. `google_mobile_ads` 5.3 → 9.2 (native iOS GMA SDK 13.11, iOS ≥ 13). `geolocator` 13 → 14. Removed unused `provider`, `intl`, `http`. `flutter/material.dart` → `material_ui` package (Flutter 3.47+ deprecation). |
| `ios/` folder | **Regenerated from the current Flutter template** (UIScene lifecycle: `AppDelegate` + `SceneDelegate`, deployment target iOS 15.0). The old folder used a pre-UIScene template, and GMA 8+ requires UIScene. |
| Bundle ID | Changed from the placeholder `com.whereiskenny.whereIsKenny` to `com.eried.whereiskenny` (matches Android). |
| Info.plist | Location (when in use) purpose strings, `GADApplicationIdentifier` (**test ID, see TODO**), SKAdNetwork, `NSAllowsLocalNetworking` for the 3D viewer, `ITSAppUsesNonExemptEncryption=false`, phone = portrait only. Removed the unused microphone purpose string. |
| Icons / splash | Regenerated for iOS (`flutter_launcher_icons`, `flutter_native_splash`). |
| Ads | New `lib/services/ads_service.dart`: Google UMP consent (GDPR) → then SDK init. Ad unit IDs per platform in `lib/config/constants.dart` (`AdConfig`). **Debug builds always use Google test ads.** iOS release currently has **no** ad unit, so it shows no ads until one is configured. |
| iOS bug fixed | "Open in Maps" used a `geo:` URI that does nothing on iOS (and the web fallback never fired). It now opens Apple Maps on iOS, `geo:` on Android, and falls back to Google Maps web. |
| Android fixes | Startup ANR (seen in Play Console, Galaxy A13): `MobileAds.initialize()` was awaited before `runApp`. It is now deferred. Gradle 9.5 / AGP 9.3.1 / Kotlin 2.4.20. **R8 keep rules** (`android/app/proguard-rules.pro`): without them the release build crashed at launch (WorkManager's Room DB, pulled in by GMA 25.x, was stripped). `kotlin.incremental=false` works around a Windows cross-drive Kotlin cache bug. |
| Checks | `flutter analyze`: 0 issues. `flutter test`: 5/5 pass. **Android release APK tested on an Android 15 emulator**: launch, live distance, Sounds, 3D model, About → Reveal → Maps, second launch → consent → banner after 30 s. No crashes. Signed `app-release.aab` builds (not uploaded to Play). |

---

## Mac steps

### 0. Prerequisites
- Latest Xcode + iOS Simulator runtime (Xcode → Settings → Components).
- Flutter **3.50.2** (`flutter channel stable && flutter upgrade`, or `fvm`).
- `flutter doctor` must be green for Xcode. Flutter uses Swift Package Manager for plugins when available. If it falls back to CocoaPods, run `sudo gem install cocoapods` or `brew install cocoapods`.

### 1. Run in the iOS Simulator
```bash
git pull
flutter clean && flutter pub get
open -a Simulator                 # boot e.g. iPhone 17 Pro
flutter devices                   # note the simulator id
flutter run -d <simulator-id>     # debug build, hot reload with r
```
First build on a fresh Mac takes a while (it downloads the Google Mobile Ads SDK).

**Fake a location** (the Simulator has no GPS):
Simulator menu → **Features → Location → Custom Location…**
- At Kenny: `69.705561`, `18.832721` → should show ≈ 0 m and "reached Kenny" behaviour
- Tromsø centre: `69.6492`, `18.9553` → a few km away
- Anywhere else (default Apple HQ) → "too far away" messages

The Simulator reports altitude 0, so the app falls back to 2D distance. That's expected.

### 2. Simulator test checklist
- [ ] Launch: native splash, no crash. **A crash right at launch almost always means `GADApplicationIdentifier` is missing or invalid.**
- [ ] Location permission prompt shows the purpose string. Deny → error state with an "open settings" path. Allow → distance updates.
- [ ] Distance tab: unit toggle m/ft, proximity beep toggle (audible), GPS accuracy dialog.
- [ ] Sounds tab: every button plays. On a real device, check playback with the silent switch on (it uses the `playback` category, so it should play).
- [ ] 3D Model tab: the WebView loads the GLB models, rotate/zoom works, x-ray slider works. (Local HTTP server → needs the `NSAllowsLocalNetworking` key, already set.)
- [ ] About screen: "reveal location" → tap opens **Apple Maps** at the sculpture. News/credit links open Safari.
- [ ] Ads: none on first launch. Relaunch → after ~30 s a **Google test banner** appears at the bottom of the Distance tab.
- [ ] iPad simulator: layout OK in landscape (iPad allows all orientations), or decide on iPhone-only (see §5).
- [ ] Dark status bar text readable on the dark background (edge-to-edge).

### 3. Real device run
Open `ios/Runner.xcworkspace` in Xcode → Runner target → **Signing & Capabilities** → pick the Team, keep **Automatically manage signing**. Then `flutter run -d <iphone-id>` (or `--release` for performance).

### 4. Before TestFlight: account-side setup
1. **Apple Developer**: register App ID `com.eried.whereiskenny` (Xcode automatic signing can do this).
2. **App Store Connect**: New App → bundle ID above, name "Where Is Kenny", primary language English, SKU e.g. `whereiskenny-ios`.
3. **AdMob** (same publisher `ca-app-pub-1987794856464100`): Apps → Add app → iOS → create a **banner** ad unit.
   - Put the iOS **app ID** (`...~...`) in `ios/Runner/Info.plist` → `GADApplicationIdentifier` (it currently holds Google's test app ID).
   - Put the **banner unit ID** (`.../...`) in `lib/config/constants.dart` → `AdConfig._iosBannerUnitId`.
   - Add the full SKAdNetwork list from Google's iOS quick-start to Info.plist (only Google's own ID is there now).
   - AdMob → **Privacy & messaging** → publish a **GDPR** message for Android + iOS. Without it the consent form never shows, and EEA users (most of this app's audience) get limited ads.
   - **ATT decision:** currently the app does NOT request App Tracking Transparency, so no IDFA and non-personalised ads on iOS (simplest App Review path). If you want ATT, add `NSUserTrackingUsageDescription` and an IDFA explainer message in AdMob Privacy & messaging. UMP will then show the ATT prompt.
4. **App Privacy (nutrition label)** in App Store Connect:
   - Location → Precise location → App functionality, not linked to user, not used for tracking. Processed on-device only.
   - Identifiers → Device ID → Third-party advertising (AdMob). Tracking: **No** unless ATT was added.
   - Usage data / diagnostics → collected by the AdMob SDK (see Google's AdMob data disclosure for iOS).
5. **Privacy policy URL**: use the same URL as the Play listing (source text: `privacy_policy.md`, wording is platform-neutral).
6. Optional: drop the "Always" location key by adding `BYPASS_PERMISSION_LOCATION_ALWAYS=1` to the geolocator pod/package preprocessor macros (see geolocator README). The app only uses when-in-use location. The key is there now only so App Store Connect doesn't reject the upload for a missing purpose string.

### 5. Build & upload to TestFlight
```bash
# bump the build number for every upload (pubspec.yaml: version: 1.0.1+20 → +21, ...)
flutter build ipa --release
# output: build/ios/ipa/*.ipa
```
Upload with **Transporter** (drag the .ipa), or Xcode → Window → Organizer → Distribute App, or:
```bash
xcrun altool --upload-app -f build/ios/ipa/*.ipa -t ios --apiKey <KEY_ID> --apiIssuer <ISSUER_ID>
```
Then in App Store Connect → TestFlight: wait for processing, add the **internal testing** group (no review needed). External testers need Beta App Review.
Export compliance is pre-answered via `ITSAppUsesNonExemptEncryption=false`.

**Screenshots** (needed for review/App Store, not internal TestFlight): 6.9" iPhone (1320×2868). iPad 13" (2064×2752) is also required while `TARGETED_DEVICE_FAMILY = 1,2`. To skip iPad, set the device family to iPhone only in Xcode (Runner → General → Supported Destinations). The Android captures are in `store_assets/` and can be redone at iOS sizes from the Simulator (⌘S).

### 6. ⚠️ App Review risks (read before external TestFlight / App Store)
- **Guideline 5.2 (intellectual property)**: the app uses South Park character names, show audio clips (`assets/sounds/`, sourced from a sound-clip site) and the Kenny likeness. Google Play accepted it, but Apple is noticeably stricter about third-party trademarks and copyrighted audio. The in-app disclaimer helps but doesn't grant rights. Expect a possible 5.2.1/5.2.2 rejection. Mitigations: lead with the real Tromsø sculpture (art/tourism angle, which the store text already does), avoid show names/imagery in the app name, icon and screenshots, and consider dropping or replacing the show audio clips for iOS.
- **Guideline 4.2 (minimum functionality)**: fine as long as the distance finder, sounds and 3D viewer all work. Make sure none of them is a broken WebView or a silent button on review devices.
- Internal TestFlight testers are **not** affected by either point (no review).

---

## Files that matter for iOS
- `ios/Runner/Info.plist`: permissions, AdMob app ID (TODO), ATS
- `ios/Runner.xcodeproj/project.pbxproj`: bundle ID, iOS 15.0, device family
- `lib/config/constants.dart`: `AdConfig` (iOS banner unit TODO)
- `lib/services/ads_service.dart`: consent + SDK init
- `pubspec.yaml`: version/build number
- Backup of the old pre-regeneration `ios/` folder is in git history (commit before this change).

## 1.1.0 (branch `feature/1.1.0`): extra iPhone checks

New features are pure Flutter (no native code changes needed). Verify on a **real iPhone** (the Simulator has no compass):

1. **Compass arrow** (`flutter_compass`, CoreLocation true heading): stand somewhere, check the arrow points the same way as Apple Maps' bearing to Kenny (69.705561, 18.832721). Rotate the phone: dial "N" should stay north. Android adds 8.8° declination in `HeadingService`; iOS must NOT (already true north).
2. **Warmer / Colder** pill appears after walking ~10 m closer/farther (GPS Simulator route is enough).
3. **Found Kenny**: within 5 m → confetti, "woohoo" sound (check it plays with the silent switch ON and OFF; expected: plays, like the soundboard), haptic.
4. **Share** (share_plus): on iPad the share popover must anchor to the button (no crash). Card PNG + caption appear in the sheet.
5. **Take selfie** (image_picker): camera permission prompt shows `NSCameraUsageDescription` text (added to Info.plist), front camera opens, photo goes to the share sheet.
6. App Privacy (App Store Connect): photos are NOT collected (they go straight to the user's share sheet), so no new data type.

- **Compass chevron (sensors_plus):** the direction marker only shows while the phone is flat (a dot while turning, a chevron once still, gone after 4 s idle). It reads the accelerometer through CoreMotion; no permission prompt or Info.plist key is needed. Check it on a real iPhone: upright = nothing; flat = chevron; turn = dot; leave it still = fades away.
