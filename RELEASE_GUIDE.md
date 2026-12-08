# Where Is Kenny: Android release guide

Package `com.eried.whereiskenny`. The version comes from `pubspec.yaml` (`version: 1.1.0+21` means versionName 1.1.0, versionCode 21). Bump the `+N` for every upload; Play rejects a reused code.

## One-time: signing

Signing is already wired in `android/app/build.gradle.kts`. It reads `android/key.properties`, which is git-ignored:

```properties
storePassword=...
keyPassword=...
keyAlias=whereiskenny
storeFile=C:/path/to/whereiskenny-release-key.jks
```

Back up the `.jks` and its passwords; every future update needs them (or Play App Signing's upload-key reset). Without `key.properties` the release build falls back to debug signing, and Play will reject that.

## Build and check

```bash
flutter analyze
flutter test
flutter build appbundle --release      # build/app/outputs/bundle/release/app-release.aab
```

Before uploading, smoke-test a release APK on an emulator. Release builds run R8, and `android/app/proguard-rules.pro` keeps the WorkManager/Room classes the ads SDK needs (without them the app crashed on launch).

```bash
flutter build apk --release
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

Field testing on a phone that has the Play version: use a debug or profile build, which installs as "Kenny DEV" (`com.eried.whereiskenny.dev`) with test ads.

## Upload (Play Console)

1. **Test and release → Production → Create new release**. Drag the `.aab` in by hand: browser automation can't upload files this large.
2. Release name `21 (1.1.0)` and release notes (keep a short English note; add translations if you like).
3. **Publishing overview**: changes made elsewhere (Data safety, store listing) wait there too. Send everything for review together.

## App content to keep in sync

- **Ads:** yes (AdMob banner, after 30 s, never on first launch). The consent form (UMP) is configured in AdMob → Privacy & messaging.
- **Data safety:** location (on-device), and through the ads SDK device IDs, approximate location (IP), app interactions, crash logs and diagnostics. All are shared for advertising, analytics and fraud prevention, and encrypted in transit. Photos and selfies are **not** collected (they go straight to the share sheet).
- **Privacy policy URL:** `https://github.com/eried/where_is_kenny_tromso/blob/main/privacy_policy.md`. The repo must stay public.
- **Store listing:** texts per language in `store/listing/<play-language-code>.txt` (Title ≤ 30, Short ≤ 80, Full ≤ 4000 characters). Screenshots in `store/screenshots/`.

## Troubleshooting

- *"Version code already used"*: bump `+N` in `pubspec.yaml`.
- *Crash on launch only in release*: check R8 keep rules first (`adb logcat -b crash`).
- *ANR on start*: never await ad/consent work before `runApp`; `AdsService` starts it after the first frame.
