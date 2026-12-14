import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('sv'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Where Is Kenny?'**
  String get appTitle;

  /// No description provided for @navDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get navDistance;

  /// No description provided for @navSounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get navSounds;

  /// No description provided for @navModel.
  ///
  /// In en, this message translates to:
  /// **'3D Model'**
  String get navModel;

  /// No description provided for @distanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Distance to Kenny'**
  String get distanceTitle;

  /// One message per line, picked at random while waiting for GPS. Line count may differ per language.
  ///
  /// In en, this message translates to:
  /// **'Mmmph mmph mmmph!\nWhere\'s Kenny?\nOh my God, where\'s Kenny?!\nKenny? KENNY!\nLooking for the golden statue...\nScanning for muffled sounds...'**
  String get loadingMessages;

  /// No description provided for @gpsAccuracyTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS Accuracy'**
  String get gpsAccuracyTitle;

  /// No description provided for @gpsCurrentAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Current accuracy: {meters} meters'**
  String gpsCurrentAccuracy(String meters);

  /// No description provided for @accuracyExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get accuracyExcellent;

  /// No description provided for @accuracyGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get accuracyGood;

  /// No description provided for @accuracyPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get accuracyPoor;

  /// No description provided for @gpsExcellentText.
  ///
  /// In en, this message translates to:
  /// **'Your GPS signal is excellent! Distance readings are very accurate.'**
  String get gpsExcellentText;

  /// No description provided for @gpsGoodText.
  ///
  /// In en, this message translates to:
  /// **'GPS signal is good. Distance may vary by a few meters.'**
  String get gpsGoodText;

  /// No description provided for @gpsPoorText.
  ///
  /// In en, this message translates to:
  /// **'GPS signal is weak. Try moving to an open area for better accuracy.'**
  String get gpsPoorText;

  /// No description provided for @compassTitle.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get compassTitle;

  /// No description provided for @compassAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Compass accuracy: ±{degrees}°'**
  String compassAccuracy(String degrees);

  /// No description provided for @compassAccuracyUnknown.
  ///
  /// In en, this message translates to:
  /// **'Compass accuracy: unknown'**
  String get compassAccuracyUnknown;

  /// No description provided for @compassGoodText.
  ///
  /// In en, this message translates to:
  /// **'Good: the arrow around the distance points straight to Kenny.'**
  String get compassGoodText;

  /// No description provided for @compassCalibrateText.
  ///
  /// In en, this message translates to:
  /// **'Not precise right now. Move your phone in a figure 8 a few times, away from cars and metal.'**
  String get compassCalibrateText;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @errorGpsOffTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS is Off'**
  String get errorGpsOffTitle;

  /// No description provided for @errorGpsOffText.
  ///
  /// In en, this message translates to:
  /// **'Enable location to find Kenny'**
  String get errorGpsOffText;

  /// No description provided for @errorPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Access Needed'**
  String get errorPermissionTitle;

  /// No description provided for @errorPermissionText.
  ///
  /// In en, this message translates to:
  /// **'We need location access to locate Kenny'**
  String get errorPermissionText;

  /// No description provided for @errorBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Blocked'**
  String get errorBlockedTitle;

  /// No description provided for @errorBlockedText.
  ///
  /// In en, this message translates to:
  /// **'Grant location permission in settings'**
  String get errorBlockedText;

  /// No description provided for @errorReducedTitle.
  ///
  /// In en, this message translates to:
  /// **'Precise Location Needed'**
  String get errorReducedTitle;

  /// No description provided for @errorReducedText.
  ///
  /// In en, this message translates to:
  /// **'Enable precise location for accurate distance'**
  String get errorReducedText;

  /// No description provided for @actionEnableGps.
  ///
  /// In en, this message translates to:
  /// **'Enable GPS'**
  String get actionEnableGps;

  /// No description provided for @actionGrantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get actionGrantPermission;

  /// No description provided for @actionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get actionOpenSettings;

  /// No description provided for @actionCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check Again'**
  String get actionCheckAgain;

  /// No description provided for @unitMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get unitMetric;

  /// No description provided for @unitImperial.
  ///
  /// In en, this message translates to:
  /// **'Imperial'**
  String get unitImperial;

  /// No description provided for @accuracyLabel.
  ///
  /// In en, this message translates to:
  /// **'Accuracy (m)'**
  String get accuracyLabel;

  /// No description provided for @soundOn.
  ///
  /// In en, this message translates to:
  /// **'Sound ON'**
  String get soundOn;

  /// No description provided for @soundOff.
  ///
  /// In en, this message translates to:
  /// **'Sound OFF'**
  String get soundOff;

  /// No description provided for @tooFarTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re too far away!'**
  String get tooFarTitle;

  /// No description provided for @tooFarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Come closer to Norway'**
  String get tooFarSubtitle;

  /// No description provided for @youFoundKenny.
  ///
  /// In en, this message translates to:
  /// **'YOU FOUND KENNY!'**
  String get youFoundKenny;

  /// 8 compass directions, comma separated, starting at North going clockwise. Use the usual abbreviations of the language.
  ///
  /// In en, this message translates to:
  /// **'N,NE,E,SE,S,SW,W,NW'**
  String get cardinals;

  /// No description provided for @compassKennyIsTo.
  ///
  /// In en, this message translates to:
  /// **'Kenny is to the {direction}'**
  String compassKennyIsTo(String direction);

  /// No description provided for @compassStraightAhead.
  ///
  /// In en, this message translates to:
  /// **'Straight ahead · {direction}'**
  String compassStraightAhead(String direction);

  /// No description provided for @compassTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn right {degrees}° · {direction}'**
  String compassTurnRight(int degrees, String direction);

  /// No description provided for @compassTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn left {degrees}° · {direction}'**
  String compassTurnLeft(int degrees, String direction);

  /// No description provided for @compassSemantics.
  ///
  /// In en, this message translates to:
  /// **'Direction to Kenny: {caption}'**
  String compassSemantics(String caption);

  /// No description provided for @warmer.
  ///
  /// In en, this message translates to:
  /// **'Warmer!'**
  String get warmer;

  /// No description provided for @colder.
  ///
  /// In en, this message translates to:
  /// **'Colder…'**
  String get colder;

  /// No description provided for @cardTitle.
  ///
  /// In en, this message translates to:
  /// **'I FOUND KENNY!'**
  String get cardTitle;

  /// No description provided for @cardVisit.
  ///
  /// In en, this message translates to:
  /// **'{date} · visit #{count}'**
  String cardVisit(String date, int count);

  /// No description provided for @takeSelfie.
  ///
  /// In en, this message translates to:
  /// **'Take selfie'**
  String get takeSelfie;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @hashtagsHint.
  ///
  /// In en, this message translates to:
  /// **'Hashtags are copied when you share: paste them in your post'**
  String get hashtagsHint;

  /// No description provided for @shareError.
  ///
  /// In en, this message translates to:
  /// **'Could not share: {error}'**
  String shareError(String error);

  /// No description provided for @shareCaption.
  ///
  /// In en, this message translates to:
  /// **'I found Kenny on Finnlandsfjellet, Tromsø! 🧡'**
  String get shareCaption;

  /// No description provided for @modelParts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get modelParts;

  /// No description provided for @modelWireframe.
  ///
  /// In en, this message translates to:
  /// **'Wireframe'**
  String get modelWireframe;

  /// No description provided for @modelPrintedIn.
  ///
  /// In en, this message translates to:
  /// **'printed in {material}'**
  String modelPrintedIn(String material);

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Kenny'**
  String get aboutTitle;

  /// No description provided for @revealTitle.
  ///
  /// In en, this message translates to:
  /// **'Reveal Location?'**
  String get revealTitle;

  /// No description provided for @revealBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reveal Kenny\'s exact location?\n\nHalf the fun is finding him yourself on Finnlandsfjellet!'**
  String get revealBody;

  /// No description provided for @keepHidden.
  ///
  /// In en, this message translates to:
  /// **'Keep it Hidden'**
  String get keepHidden;

  /// No description provided for @reveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get reveal;

  /// No description provided for @statueTitle.
  ///
  /// In en, this message translates to:
  /// **'The Kenny Statue'**
  String get statueTitle;

  /// No description provided for @statueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Finnlandsfjellet, Tromsø, Norway'**
  String get statueSubtitle;

  /// No description provided for @mysteryTitle.
  ///
  /// In en, this message translates to:
  /// **'The Mystery on the Mountain'**
  String get mysteryTitle;

  /// No description provided for @mysteryBody.
  ///
  /// In en, this message translates to:
  /// **'In July 2025, hikers on Finnlandsfjellet mountain in Tromsø, Norway, discovered something unusual. A golden bronze statue standing in a ring of carefully arranged stones.\n\nAina Wikestad Sundfær (52) was hiking with her dog when she spotted something shiny in the open landscape. At first, she thought it was a Buddha or religious figure. But the hidden face and distinctive hood revealed the truth. It was Kenny McCormick from South Park!\n\nThe mysterious appearance made national news and became a summer sensation in northern Norway.'**
  String get mysteryBody;

  /// No description provided for @artistTitle.
  ///
  /// In en, this message translates to:
  /// **'The Artist Behind the Statue'**
  String get artistTitle;

  /// Keep the Norwegian words "beriker naturen" and "nordlys" as they are, with their explanation.
  ///
  /// In en, this message translates to:
  /// **'The mystery was solved when the artist came forward. Erwin Ried, a Chilean software engineer living in Tromsø, created the statue.\n\nKenny had to \"come out\" earlier than planned when a local newspaper discovered an old Reddit post about the statue\'s construction. The post sparked an unexpected cultural divide. Americans criticized placing a statue in pristine nature, while Norwegians embraced it with enthusiasm. Some Norwegians even argued that Kenny \"beriker naturen\" (enriches nature), adding character to the mountain landscape.\n\nWhen asked why Kenny, Erwin explained:\n\"South Park is my favorite series! I feel Kenny and Tromsø are a good match. He\'s going to love the snow, the northern lights (nordlys) and more.\"\n\nTogether with his friend Cristophe Dierick, Erwin carried the 14 kg Kenny sculpture up to Finnlandsfjellet.'**
  String get artistBody;

  /// No description provided for @creationTitle.
  ///
  /// In en, this message translates to:
  /// **'The Creation'**
  String get creationTitle;

  /// No description provided for @creationBody.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t just any statue. It\'s a labor of love and engineering:\n\n• 14 kilograms of ABS plastic\n• 3D printed over two weeks\n• Printed in multiple parts\n• Countless hours of assembly and gluing\n• Weather-resistant construction\n• Carried up the mountain by two people\n\nThe statue was designed to withstand harsh Arctic conditions. From freezing winters to midnight sun summers.\n\nSee Credits section below for 3D model and printing details.'**
  String get creationBody;

  /// No description provided for @locationTitle.
  ///
  /// In en, this message translates to:
  /// **'The Location'**
  String get locationTitle;

  /// No description provided for @revealLocation.
  ///
  /// In en, this message translates to:
  /// **'Reveal Location'**
  String get revealLocation;

  /// No description provided for @kennysLocation.
  ///
  /// In en, this message translates to:
  /// **'Kenny\'s Location'**
  String get kennysLocation;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @altitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get altitude;

  /// No description provided for @altitudeValue.
  ///
  /// In en, this message translates to:
  /// **'{meters} meters'**
  String altitudeValue(String meters);

  /// No description provided for @tapToOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Tap to open in Maps'**
  String get tapToOpenMaps;

  /// No description provided for @officialTitle.
  ///
  /// In en, this message translates to:
  /// **'Official Response'**
  String get officialTitle;

  /// No description provided for @officialBody.
  ///
  /// In en, this message translates to:
  /// **'Henrik Romsaas, outdoor recreation advisor in Tromsø municipality, told Nordlys newspaper:\n\n\"Kenny doesn\'t have permission to \'live\' on Finnlandsfjellet. However, as long as there\'s no pollution from it and it doesn\'t pose a danger to others or obstruct passage, I think it can just stay there until someone decides otherwise.\"'**
  String get officialBody;

  /// No description provided for @whyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why Kenny?'**
  String get whyTitle;

  /// Keep both quoted South Park catchphrases in English exactly as written (they are the famous original lines).
  ///
  /// In en, this message translates to:
  /// **'\"Oh my God, they placed Kenny!\"\n\nKenny McCormick is known for his muffled speech (due to his hood), his unfortunate tendency to die in nearly every episode, and his immortal catchphrase: \"Oh my God, they killed Kenny! You bastard!\"\n\nThe choice of Kenny represents humor, resilience, and the unexpected joy of finding something absurd in a beautiful, remote place.'**
  String get whyBody;

  /// No description provided for @newsTitle.
  ///
  /// In en, this message translates to:
  /// **'In the News'**
  String get newsTitle;

  /// No description provided for @tagTitle.
  ///
  /// In en, this message translates to:
  /// **'Tag Kenny Online'**
  String get tagTitle;

  /// No description provided for @hashtagsCopied.
  ///
  /// In en, this message translates to:
  /// **'Hashtags copied to clipboard!'**
  String get hashtagsCopied;

  /// No description provided for @tapToCopyHashtags.
  ///
  /// In en, this message translates to:
  /// **'Tap to copy all hashtags'**
  String get tapToCopyHashtags;

  /// No description provided for @visitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit Kenny'**
  String get visitTitle;

  /// No description provided for @visitBody.
  ///
  /// In en, this message translates to:
  /// **'Kenny is waiting for you! Whether you\'re a South Park fan, a hiking enthusiast, or someone who appreciates creative art installations, the trek to meet Kenny is worth it.\n\nDon\'t forget to:\n• Take a photo with Kenny\n• Respect the stone ring arrangement\n• Leave no trace (except footprints)\n• Share your visit online!'**
  String get visitBody;

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get creditsTitle;

  /// No description provided for @creditAppStatue.
  ///
  /// In en, this message translates to:
  /// **'App & Statue'**
  String get creditAppStatue;

  /// No description provided for @credit3dModel.
  ///
  /// In en, this message translates to:
  /// **'3D Model'**
  String get credit3dModel;

  /// No description provided for @creditPrintedOn.
  ///
  /// In en, this message translates to:
  /// **'Printed on'**
  String get creditPrintedOn;

  /// No description provided for @creditSounds.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get creditSounds;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'DISCLAIMER'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'South Park, Kenny McCormick, and all related characters and elements are trademarks of Comedy Central / Paramount Global.\n\nThis is an unofficial fan project. Neither this app nor its creator have any affiliation with, authorization from, or endorsement by Comedy Central, Paramount, South Park Studios, Matt Stone, or Trey Parker.\n\nThis project was made with love and respect for the show. No copyright infringement is intended.'**
  String get disclaimerBody;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @privacySettings.
  ///
  /// In en, this message translates to:
  /// **'Privacy settings'**
  String get privacySettings;

  /// Funny messages, one per line, shown at random when more than 100 km away. Translate freely/adapt jokes; line count may differ.
  ///
  /// In en, this message translates to:
  /// **'Kenny is waiting for you in Tromsø, Norway!\nTime to book a flight to the Arctic!\nNorway is calling... will you answer?\nKenny can\'t even see you from here.\nYou\'re so far, Kenny thinks you\'re a myth.\nPlot twist: you need to actually travel there.\nGPS says: \'Are you serious right now?\'\nKenny: \'I\'ll just wait here... forever, I guess.\'\nYou could walk, but I wouldn\'t recommend it.\nKenny\'s getting cold waiting for you.'**
  String get msgTooFar;

  /// 50-100 km away. One per line.
  ///
  /// In en, this message translates to:
  /// **'Still pretty far, but at least you\'re trying!\nYou\'re in the general vicinity of Norway, maybe?\nKenny can almost sense your presence... not really.\nMarathon runners would be tired by now.\nHave you considered teleportation?\nA scenic drive awaits!\nYou\'re getting warmer... well, geographically colder actually.\nKenny: \'Is someone coming? Hello?\'\nThe journey of a thousand miles begins with... many more miles.\nPack some snacks, this will take a while.'**
  String get msgVeryFar;

  /// 10-50 km away. One per line.
  ///
  /// In en, this message translates to:
  /// **'Long way to go, but worth it!\nKeep moving, you\'ll get there eventually!\nKenny\'s up there somewhere, waiting...\nPerfect distance for an adventure!\nGrab a coffee, you\'ve got some ground to cover.\nThe Arctic wind is calling your name!\nKenny: \'I can wait. I\'m made of plastic.\'\nYou\'re on the right track!\nJust a few more hills... and mountains... and fjords.\nThis is what legs are for!\nA healthy hike never hurt anyone.\nKenny\'s practicing his poses for your arrival.\nThe view will be worth it!\nAdventure mode: ACTIVATED'**
  String get msgFar;

  /// 5-10 km away. One per line.
  ///
  /// In en, this message translates to:
  /// **'Getting somewhere now!\nKenny\'s starting to get excited!\nNot bad! Keep it up!\nYou could jog this in... a while.\nThe mountain air is getting closer!\nKenny: \'I think I hear footsteps!\'\nYou\'re making progress, champ!\nThe statue awaits its visitor!\nA brisk walk... for several hours.\nKenny\'s polishing his hood for you!\nYou\'re officially \'in the area\'!\nLocal GPS: \'Getting warmer!\'\nKenny can almost smell your determination.\nThe countdown has begun!'**
  String get msgMediumFar;

  /// 1-5 km away. One per line.
  ///
  /// In en, this message translates to:
  /// **'Getting warmer...\nKenny senses a disturbance in the force!\nYou\'re in the neighborhood!\nNot far now, keep going!\nThe final stretch approaches!\nKenny: \'Mmmph mmph!\' (That\'s excitement)\nYou could sprint this! Don\'t, but you could.\nAlmost within shouting distance!\nThe mountain is right there!\nKenny\'s doing a little dance!\nYou can almost feel the 14kg of ABS plastic!\nThis is getting real!\nThe legend awaits!\nFinal boss territory!\nKenny\'s getting nervous with anticipation!\nYour quest is nearing completion!'**
  String get msgGettingCloser;

  /// 500 m - 1 km away. One per line.
  ///
  /// In en, this message translates to:
  /// **'So close! Kenny is nearby!\nYou\'re practically neighbors now!\nJust a short walk away!\nKenny: \'I can hear your phone!\'\nThe orange parka is near...\nYou might see a glint of gold!\nAlmost time for a selfie!\nKenny\'s preparing his best pose!\nThe stone ring awaits!\nJust over that hill... maybe.\nGetting that Arctic workout!\nKenny\'s heart would be racing if he had one!\nThe moment approaches!\nCheck your camera battery!\nYou\'re in the final stretch!'**
  String get msgPrettyClose;

  /// 100-500 m away. One per line.
  ///
  /// In en, this message translates to:
  /// **'Look around, Kenny\'s close!\nKenny can probably see you!\nTime to start looking!\nThe orange figure awaits!\nYou\'re basically there!\nKenny: \'Over here!\'\nCan you see the stones?\nThe sacred ground is near!\nPhoto opportunity approaching!\nKenny\'s waving! (Not really, he\'s plastic)\nEyes peeled for orange!\nThe mystery reveals itself!\nYou\'re writing history!\nThe statue is within reach!\nKenny\'s doing his best statue impression!\nAlmost touching distance!'**
  String get msgVeryClose;

  /// 50-100 m away. One per line.
  ///
  /// In en, this message translates to:
  /// **'You\'re SO CLOSE!\nKenny\'s right there!\nJust a few more steps!\nCan you see the orange?!\nTHE LEGEND IS NEAR!\nKenny: \'MMMPH MMPH MMPH!\'\nVictory is imminent!\nYour quest is almost complete!\nThe 14kg of glory awaits!\nStone ring spotted?\nKenny\'s doing a happy dance!\nAchievement nearly unlocked!\nThe prophecy fulfills!\nFinal approach!\nPrepare for awesomeness!'**
  String get msgAlmostThere;

  /// 10-50 m away. One per line. Shouting (caps) is intentional.
  ///
  /// In en, this message translates to:
  /// **'RIGHT THERE!\nKENNY IS LITERALLY RIGHT THERE!\nTURN AROUND!\nYOU CAN TOUCH HIM!\nTHE MOMENT HAS COME!\nKenny: *excited plastic noises*\nGOAL IN SIGHT!\nVICTORY DANCE TIME!\nTHE LEGEND STANDS BEFORE YOU!\n14 KG OF PURE ART!\nTAKE THE PHOTO!\nBASK IN THE GLORY!\nYOU FOUND HIM!\nTHE QUEST IS COMPLETE!\nKENNY APPROVES!'**
  String get msgSoClose;

  /// Under 10 m. One per line.
  ///
  /// In en, this message translates to:
  /// **'YOU\'RE BASICALLY THERE!\nGIVE KENNY A HUG!\nACHIEVEMENT UNLOCKED: KENNY FOUND!\nYOU DID IT! YOU ACTUALLY DID IT!\nKenny: \'Mmmph!\' (Welcome!)\nThe stone ring welcomes you!\n14 kg of ABS plastic glory!\nYou found the Arctic Kenny!\nThis is the moment!\nThe mysterious statue reveals itself!\nTake ALL the photos!\nKenny appreciates your dedication!\nArctic legend status: ACHIEVED!\nYou\'re now part of the story!\nKenny\'s been waiting for you!\nThe journey was worth it!\nDon\'t forget to take a photo!\nKenny: *happy muffled sounds*\nYou made the pilgrimage!\nLEGENDARY!'**
  String get msgYouMadeIt;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fi',
    'fr',
    'it',
    'ja',
    'ko',
    'nb',
    'nl',
    'pl',
    'sv',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'sv':
      return AppLocalizationsSv();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
