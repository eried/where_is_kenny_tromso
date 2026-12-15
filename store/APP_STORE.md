# App Store Connect: what to paste where

App: Where Is Kenny, app id 6844592198, bundle com.eried.whereiskenny.
Fields are in App Store Connect → the app → Distribution (version page) unless noted.
Translations of the description can come from `store/listing/*.txt` (same text as Google Play).

---

## 1. App Information (left sidebar → General → App Information)

| Field | Value |
|---|---|
| Name (30) | `Where Is Kenny` |
| Subtitle (30) | `Find Tromsø's Kenny sculpture` |
| Primary category | Travel |
| Secondary category | Entertainment |
| Content rights | Answered **No** by the developer (Dec 2026) |

## 2. Version page (Distribution → iOS App 1.1.1)

**Promotional text (170):**
```
A 14 kg Kenny sculpture appeared on a mountain above Tromsø, Norway. Follow the compass, listen to the beeper and find him.
```

**Description:**
```
Where Is Kenny guides you to a 14 kg, 3D-printed sculpture of Kenny that mysteriously appeared on Finnlandsfjellet mountain in Tromsø, Norway, in summer 2025 and made national news. It is a piece of fan art standing in the open, and this app helps hikers and visitors find it.

Features:
• Live distance to the sculpture, in metres or feet
• Compass arrow that shows which way to walk
• "Warmer / colder" hints as you move
• Proximity beeper that speeds up as you get closer
• A celebration when you find him, with a shareable card and a selfie button (#WhereIsKennyNorway)
• Soundboard and an interactive 3D model of the sculpture
• The story behind the sculpture, the artist and the news coverage
• Available in 13 languages

Dress for Arctic weather, respect the stone ring around the sculpture and leave no trace.

Your location is only used on your phone to calculate the distance; it is never sent to us.

This is an unofficial, independent fan project about a real sculpture in Tromsø. It is not affiliated with, sponsored or endorsed by South Park Studios, Comedy Central, Paramount or the creators of South Park. All related names and characters are trademarks of their respective owners.
```

**Keywords (100, comma separated, no spaces; never put "South Park" here, Apple rejects trademarks in keywords):**
```
tromsø,tromso,norway,statue,sculpture,hike,finnlandsfjellet,compass,treasure hunt,tourist,arctic,art
```

| Field | Value |
|---|---|
| Support URL | `https://ried.cl` |
| Marketing URL | `https://ried.cl` (app-ads.txt lives there) |
| Copyright | `2026 Erwin Ried` |
| Version / build | 1.1.1, build 29 |

## 3. Privacy policy (sidebar → App Privacy)

Privacy Policy URL: `https://github.com/eried/where_is_kenny_tromso/blob/main/privacy_policy.md`
(Already covers iOS, location, camera/sharing and AdMob. The repo must stay public.)

## 4. App Privacy answers (sidebar → App Privacy → Get Started)

"Do you or your third-party partners collect data from this app?" → **Yes** (AdMob does).

Declare these. For each: **Third-Party Advertising** (and **Analytics** where noted), **not linked** to the user's identity, **not used for tracking**.

| Category → type | Purposes |
|---|---|
| Identifiers → **Device ID** | Third-Party Advertising, Analytics |
| Usage Data → **Product Interaction** | Third-Party Advertising, Analytics |
| Usage Data → **Advertising Data** | Third-Party Advertising, Analytics |
| Diagnostics → **Crash Data**, **Performance Data**, **Other Diagnostic Data** | Analytics |

Do **not** declare any Location: coarse location collection by the AdMob SDK is switched off in `ios/Runner/AppDelegate.swift`, and precise location is only used on the phone for the distance and never leaves it, or Photos (photos go straight to the share sheet, the app never uploads them). Not "used for tracking" because the app never asks for App Tracking Transparency, so the advertising identifier (IDFA) is not available.

Cross-check against Google's own list: https://developers.google.com/admob/ios/privacy/data-disclosure

## 5. Age rating (sidebar → App Information → Age Rating → Edit)

Answer **None** everywhere except:
- Profanity or Crude Humor → **Infrequent/Mild** (soundboard clips such as "bastards")
- Cartoon or Fantasy Violence → **Infrequent/Mild** ("they killed Kenny")

Result (Dec 2026): **9+** globally (12+ in Vietnam and Korea). Advertising = Yes in step 1. Also: unrestricted web access No, gambling No, user-generated content No.

## 6. Pricing and availability (sidebar → Pricing and Availability)

Price: **Free (0)**. Availability: 174 countries, all except **China mainland**.

## 7. App Review Information (version page, bottom)

Sign-in required: **No**. Contact: your name, phone, email.

**Notes:**
```
Where Is Kenny is a tourist guide to a real, physical sculpture: a 14 kg 3D-printed fan-art figure that was placed on Finnlandsfjellet mountain in Tromsø, Norway (69.7056 N, 18.8327 E) in 2025 and covered by Norwegian national media (links inside the app under About).

How to review from anywhere:
1. Allow location when asked. The main screen shows the live distance and a compass arrow towards the sculpture in Tromsø; this works from any location.
2. Turn on the proximity beeper (speaker button). It beeps slower the farther away you are.
3. The Sounds tab is a soundboard; the 3D Model tab shows a model of the sculpture you can rotate.
4. About → Reveal Location opens the sculpture's position in Apple Maps.
5. The "found Kenny" celebration only triggers within a few metres of the sculpture. To see it in the Simulator, set a custom location of 69.705561, 18.832721 (Features → Location → Custom Location).

Location is used only while the app is open, only on the device, and never sent anywhere. Ads are Google AdMob banners with Google's consent form for EEA/UK users; the app does not use App Tracking Transparency.

This is an independent, unofficial fan project about the sculpture. It is not affiliated with, sponsored or endorsed by South Park Studios, Comedy Central or Paramount.
```

**Content rights:** the sounds in `assets/sounds/` are the developer's own AI-made sound-alikes, not audio copied from the show. The app still shows a third-party character (Kenny's name and look), but the developer answered Content Rights "No". If Apple raises guideline 5.2 anyway, explain the sounds are original and the app documents a real sculpture; the fallback is hiding the Sounds tab on iOS.

## 8. Screenshots

The version page hides them: in "Product Page Information" open the **Header and Search Results ⌄** dropdown → **App Previews and Screenshots**. Required sets: **iPhone with Dynamic Island (medium display)**, 1206x2622 (`store/screenshots/ios/iphone-medium`, from the iPhone 17 Pro simulator), and **iPad 13"** (`store/screenshots/ios/ipad`). Don't use "Add for Review" on single assets in Asset Library: that puts them in a separate submission and blocks the version.

## 9. Submit

Attach build 29 under "Build", Save, **Add for Review**, then **Submit to App Review**.
After approval: AdMob → Apps → iOS row → **Add store** → pick the App Store listing.

## 10. Localizations (added for 1.1.1)

12 languages besides English (German, Spanish (Spain), Finnish, French, Italian, Japanese, Korean, Dutch, Norwegian, Polish, Swedish, Chinese (Simplified)):
- App Information: name `Where Is Kenny` and a translated subtitle (max 30 chars).
- Version page: description = FULL, promotional text = SHORT from `store/listing/<locale>.txt`; English keywords; Support and Marketing URL `https://ried.cl`.
- App Privacy: the privacy policy URL has to be set per language (Edit dialog, language switch inside it).
Screenshots fall back to the English ones.
