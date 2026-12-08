# Where Is Kenny?

A Flutter app (Android + iOS) that guides you to the 14 kg, 3D-printed Kenny statue on **Finnlandsfjellet, Tromsø, Norway**, the one that appeared in summer 2025 and made national news.

[Get it on Google Play](https://play.google.com/store/apps/details?id=com.eried.whereiskenny) · Found him? Post it with **#WhereIsKennyNorway**

<p>
  <img src="store/screenshots/phone/1_compass.png" width="200" alt="Compass ring and distance">
  <img src="store/screenshots/phone/2_warmer.png" width="200" alt="Warmer / colder">
  <img src="store/screenshots/phone/3_found.png" width="200" alt="Found Kenny card">
  <img src="store/screenshots/phone/4_about.png" width="200" alt="The story">
</p>

## Features

- **Distance to Kenny**: live GPS distance (3D, including altitude), metric or imperial.
- **Compass ring**: hold the phone flat and a small glowing arrow on a faint ring around the distance points at Kenny (true-north corrected). It shows as a dot while you turn and fades away when idle.
- **Warmer / colder** hints that ignore GPS jitter.
- **Proximity beeper**: steady rhythm that speeds up as you get closer.
- **"You found Kenny!"**: confetti, sound, a shareable card and a **Take selfie** button. Sharing goes through the phone's own share sheet, so there's no server and no account; hashtags are copied for Instagram.
- **Soundboard** and an interactive **3D model** of the statue.
- **The story**: the artist, the news coverage and the official response.
- **13 languages** following the phone's language: English, Norsk, Deutsch, Español, Français, Italiano, Nederlands, Svenska, Suomi, Polski, 中文, 日本語, 한국어.

Privacy: location is used only on the phone; ads via Google AdMob with a consent form in the EEA/UK/CH. See [privacy_policy.md](privacy_policy.md).

## Development

Requires Flutter 3.50+ (Dart 3.14). Android: AGP 9, Gradle 9.5, Java 17+.

```bash
flutter pub get
flutter test          # 80+ unit/widget tests (beeper timing, compass math, l10n, ...)
flutter run           # debug build installs as "Kenny DEV" (com.eried.whereiskenny.dev)
```

Debug and profile builds use Google's test ad units and a separate app ID, so they install next to the Play Store version for field testing.

Release:

```bash
flutter build appbundle --release   # needs android/key.properties + keystore (not in git)
```

iOS is built on a Mac: see [IOS_PORTING.md](IOS_PORTING.md).

### Translations

UI texts live in `lib/l10n/app_<lang>.arb` (English is the template). Distance messages are one joke per line, so each language can have its own. `flutter test` checks every language for missing keys and placeholders. Store listing texts are in `store/listing/`.

Not translated on purpose: soundboard names and audio, hashtags, news headlines, and the South Park catchphrases.

### Project layout

```
lib/
  app.dart                     navigation, locale selection
  config/                      Kenny's coordinates, distance messages
  features/distance/           distance screen, compass ring, warmer/colder, celebration
  features/soundboard/         soundboard (assets/config/sounds.json)
  features/model_viewer/       3D model (assets/config/model_config.json)
  features/about/              story, credits, privacy links
  services/                    location, heading, beeper, audio, ads, sharing
  l10n/                        translations (.arb) + generated code
test/                          unit and widget tests
store/                         Play listing texts and screenshots
```

## Kenny's location

69.705561° N, 18.832721° E, 488.8 m. (The app hides it behind a "Reveal" button: finding him is the fun part.)

## Credits & disclaimer

App and statue by [Erwin Ried](https://ried.cl). 3D model by JHN_K on Cults3D. Sounds from MyInstants.

South Park, Kenny McCormick and related characters are trademarks of Comedy Central / Paramount Global. This is an unofficial fan project, not affiliated with or endorsed by them.
