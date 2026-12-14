// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Where Is Kenny?';

  @override
  String get navDistance => 'Distance';

  @override
  String get navSounds => 'Sounds';

  @override
  String get navModel => '3D Model';

  @override
  String get distanceTitle => 'Distance to Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nWhere\'s Kenny?\nOh my God, where\'s Kenny?!\nKenny? KENNY!\nLooking for the golden statue...\nScanning for muffled sounds...';

  @override
  String get gpsAccuracyTitle => 'GPS Accuracy';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Current accuracy: $meters meters';
  }

  @override
  String get accuracyExcellent => 'Excellent';

  @override
  String get accuracyGood => 'Good';

  @override
  String get accuracyPoor => 'Poor';

  @override
  String get gpsExcellentText =>
      'Your GPS signal is excellent! Distance readings are very accurate.';

  @override
  String get gpsGoodText =>
      'GPS signal is good. Distance may vary by a few meters.';

  @override
  String get gpsPoorText =>
      'GPS signal is weak. Try moving to an open area for better accuracy.';

  @override
  String get compassTitle => 'Compass';

  @override
  String compassAccuracy(String degrees) {
    return 'Compass accuracy: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Compass accuracy: unknown';

  @override
  String get compassGoodText =>
      'Good: the arrow around the distance points straight to Kenny.';

  @override
  String get compassCalibrateText =>
      'Not precise right now. Move your phone in a figure 8 a few times, away from cars and metal.';

  @override
  String get gotIt => 'Got it';

  @override
  String get errorGpsOffTitle => 'GPS is Off';

  @override
  String get errorGpsOffText => 'Enable location to find Kenny';

  @override
  String get errorPermissionTitle => 'Location Access Needed';

  @override
  String get errorPermissionText => 'We need location access to locate Kenny';

  @override
  String get errorBlockedTitle => 'Location Blocked';

  @override
  String get errorBlockedText => 'Grant location permission in settings';

  @override
  String get errorReducedTitle => 'Precise Location Needed';

  @override
  String get errorReducedText =>
      'Enable precise location for accurate distance';

  @override
  String get actionEnableGps => 'Enable GPS';

  @override
  String get actionGrantPermission => 'Grant Permission';

  @override
  String get actionOpenSettings => 'Open Settings';

  @override
  String get actionCheckAgain => 'Check Again';

  @override
  String get unitMetric => 'Metric';

  @override
  String get unitImperial => 'Imperial';

  @override
  String get accuracyLabel => 'Accuracy (m)';

  @override
  String get soundOn => 'Sound ON';

  @override
  String get soundOff => 'Sound OFF';

  @override
  String get tooFarTitle => 'You\'re too far away!';

  @override
  String get tooFarSubtitle => 'Come closer to Norway';

  @override
  String get youFoundKenny => 'YOU FOUND KENNY!';

  @override
  String get cardinals => 'N,NE,E,SE,S,SW,W,NW';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny is to the $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Straight ahead · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Turn right $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Turn left $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Direction to Kenny: $caption';
  }

  @override
  String get warmer => 'Warmer!';

  @override
  String get colder => 'Colder…';

  @override
  String get cardTitle => 'I FOUND KENNY!';

  @override
  String cardVisit(String date, int count) {
    return '$date · visit #$count';
  }

  @override
  String get takeSelfie => 'Take selfie';

  @override
  String get share => 'Share';

  @override
  String get close => 'Close';

  @override
  String get hashtagsHint =>
      'Hashtags are copied when you share: paste them in your post';

  @override
  String shareError(String error) {
    return 'Could not share: $error';
  }

  @override
  String get shareCaption => 'I found Kenny on Finnlandsfjellet, Tromsø! 🧡';

  @override
  String get modelParts => 'Parts';

  @override
  String get modelWireframe => 'Wireframe';

  @override
  String modelPrintedIn(String material) {
    return 'printed in $material';
  }

  @override
  String get aboutTitle => 'About Kenny';

  @override
  String get revealTitle => 'Reveal Location?';

  @override
  String get revealBody =>
      'Are you sure you want to reveal Kenny\'s exact location?\n\nHalf the fun is finding him yourself on Finnlandsfjellet!';

  @override
  String get keepHidden => 'Keep it Hidden';

  @override
  String get reveal => 'Reveal';

  @override
  String get statueTitle => 'The Kenny Statue';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norway';

  @override
  String get mysteryTitle => 'The Mystery on the Mountain';

  @override
  String get mysteryBody =>
      'In July 2025, hikers on Finnlandsfjellet mountain in Tromsø, Norway, discovered something unusual. A golden bronze statue standing in a ring of carefully arranged stones.\n\nAina Wikestad Sundfær (52) was hiking with her dog when she spotted something shiny in the open landscape. At first, she thought it was a Buddha or religious figure. But the hidden face and distinctive hood revealed the truth. It was Kenny McCormick from South Park!\n\nThe mysterious appearance made national news and became a summer sensation in northern Norway.';

  @override
  String get artistTitle => 'The Artist Behind the Statue';

  @override
  String get artistBody =>
      'The mystery was solved when the artist came forward. Erwin Ried, a Chilean software engineer living in Tromsø, created the statue.\n\nKenny had to \"come out\" earlier than planned when a local newspaper discovered an old Reddit post about the statue\'s construction. The post sparked an unexpected cultural divide. Americans criticized placing a statue in pristine nature, while Norwegians embraced it with enthusiasm. Some Norwegians even argued that Kenny \"beriker naturen\" (enriches nature), adding character to the mountain landscape.\n\nWhen asked why Kenny, Erwin explained:\n\"South Park is my favorite series! I feel Kenny and Tromsø are a good match. He\'s going to love the snow, the northern lights (nordlys) and more.\"\n\nTogether with his friend Cristophe Dierick, Erwin carried the 14 kg Kenny sculpture up to Finnlandsfjellet.';

  @override
  String get creationTitle => 'The Creation';

  @override
  String get creationBody =>
      'This isn\'t just any statue. It\'s a labor of love and engineering:\n\n• 14 kilograms of ABS plastic\n• 3D printed over two weeks\n• Printed in multiple parts\n• Countless hours of assembly and gluing\n• Weather-resistant construction\n• Carried up the mountain by two people\n\nThe statue was designed to withstand harsh Arctic conditions. From freezing winters to midnight sun summers.\n\nSee Credits section below for 3D model and printing details.';

  @override
  String get locationTitle => 'The Location';

  @override
  String get revealLocation => 'Reveal Location';

  @override
  String get kennysLocation => 'Kenny\'s Location';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get altitude => 'Altitude';

  @override
  String altitudeValue(String meters) {
    return '$meters meters';
  }

  @override
  String get tapToOpenMaps => 'Tap to open in Maps';

  @override
  String get officialTitle => 'Official Response';

  @override
  String get officialBody =>
      'Henrik Romsaas, outdoor recreation advisor in Tromsø municipality, told Nordlys newspaper:\n\n\"Kenny doesn\'t have permission to \'live\' on Finnlandsfjellet. However, as long as there\'s no pollution from it and it doesn\'t pose a danger to others or obstruct passage, I think it can just stay there until someone decides otherwise.\"';

  @override
  String get whyTitle => 'Why Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick is known for his muffled speech (due to his hood), his unfortunate tendency to die in nearly every episode, and his immortal catchphrase: \"Oh my God, they killed Kenny! You bastard!\"\n\nThe choice of Kenny represents humor, resilience, and the unexpected joy of finding something absurd in a beautiful, remote place.';

  @override
  String get newsTitle => 'In the News';

  @override
  String get tagTitle => 'Tag Kenny Online';

  @override
  String get hashtagsCopied => 'Hashtags copied to clipboard!';

  @override
  String get tapToCopyHashtags => 'Tap to copy all hashtags';

  @override
  String get visitTitle => 'Visit Kenny';

  @override
  String get visitBody =>
      'Kenny is waiting for you! Whether you\'re a South Park fan, a hiking enthusiast, or someone who appreciates creative art installations, the trek to meet Kenny is worth it.\n\nDon\'t forget to:\n• Take a photo with Kenny\n• Respect the stone ring arrangement\n• Leave no trace (except footprints)\n• Share your visit online!';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditAppStatue => 'App & Statue';

  @override
  String get credit3dModel => '3D Model';

  @override
  String get creditPrintedOn => 'Printed on';

  @override
  String get creditSounds => 'Sound effects';

  @override
  String get disclaimerTitle => 'DISCLAIMER';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick, and all related characters and elements are trademarks of Comedy Central / Paramount Global.\n\nThis is an unofficial fan project. Neither this app nor its creator have any affiliation with, authorization from, or endorsement by Comedy Central, Paramount, South Park Studios, Matt Stone, or Trey Parker.\n\nThis project was made with love and respect for the show. No copyright infringement is intended.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get privacySettings => 'Privacy settings';

  @override
  String get msgTooFar =>
      'Kenny is waiting for you in Tromsø, Norway!\nTime to book a flight to the Arctic!\nNorway is calling... will you answer?\nKenny can\'t even see you from here.\nYou\'re so far, Kenny thinks you\'re a myth.\nPlot twist: you need to actually travel there.\nGPS says: \'Are you serious right now?\'\nKenny: \'I\'ll just wait here... forever, I guess.\'\nYou could walk, but I wouldn\'t recommend it.\nKenny\'s getting cold waiting for you.';

  @override
  String get msgVeryFar =>
      'Still pretty far, but at least you\'re trying!\nYou\'re in the general vicinity of Norway, maybe?\nKenny can almost sense your presence... not really.\nMarathon runners would be tired by now.\nHave you considered teleportation?\nA scenic drive awaits!\nYou\'re getting warmer... well, geographically colder actually.\nKenny: \'Is someone coming? Hello?\'\nThe journey of a thousand miles begins with... many more miles.\nPack some snacks, this will take a while.';

  @override
  String get msgFar =>
      'Long way to go, but worth it!\nKeep moving, you\'ll get there eventually!\nKenny\'s up there somewhere, waiting...\nPerfect distance for an adventure!\nGrab a coffee, you\'ve got some ground to cover.\nThe Arctic wind is calling your name!\nKenny: \'I can wait. I\'m made of plastic.\'\nYou\'re on the right track!\nJust a few more hills... and mountains... and fjords.\nThis is what legs are for!\nA healthy hike never hurt anyone.\nKenny\'s practicing his poses for your arrival.\nThe view will be worth it!\nAdventure mode: ACTIVATED';

  @override
  String get msgMediumFar =>
      'Getting somewhere now!\nKenny\'s starting to get excited!\nNot bad! Keep it up!\nYou could jog this in... a while.\nThe mountain air is getting closer!\nKenny: \'I think I hear footsteps!\'\nYou\'re making progress, champ!\nThe statue awaits its visitor!\nA brisk walk... for several hours.\nKenny\'s polishing his hood for you!\nYou\'re officially \'in the area\'!\nLocal GPS: \'Getting warmer!\'\nKenny can almost smell your determination.\nThe countdown has begun!';

  @override
  String get msgGettingCloser =>
      'Getting warmer...\nKenny senses a disturbance in the force!\nYou\'re in the neighborhood!\nNot far now, keep going!\nThe final stretch approaches!\nKenny: \'Mmmph mmph!\' (That\'s excitement)\nYou could sprint this! Don\'t, but you could.\nAlmost within shouting distance!\nThe mountain is right there!\nKenny\'s doing a little dance!\nYou can almost feel the 14kg of ABS plastic!\nThis is getting real!\nThe legend awaits!\nFinal boss territory!\nKenny\'s getting nervous with anticipation!\nYour quest is nearing completion!';

  @override
  String get msgPrettyClose =>
      'So close! Kenny is nearby!\nYou\'re practically neighbors now!\nJust a short walk away!\nKenny: \'I can hear your phone!\'\nThe orange parka is near...\nYou might see a glint of gold!\nAlmost time for a selfie!\nKenny\'s preparing his best pose!\nThe stone ring awaits!\nJust over that hill... maybe.\nGetting that Arctic workout!\nKenny\'s heart would be racing if he had one!\nThe moment approaches!\nCheck your camera battery!\nYou\'re in the final stretch!';

  @override
  String get msgVeryClose =>
      'Look around, Kenny\'s close!\nKenny can probably see you!\nTime to start looking!\nThe orange figure awaits!\nYou\'re basically there!\nKenny: \'Over here!\'\nCan you see the stones?\nThe sacred ground is near!\nPhoto opportunity approaching!\nKenny\'s waving! (Not really, he\'s plastic)\nEyes peeled for orange!\nThe mystery reveals itself!\nYou\'re writing history!\nThe statue is within reach!\nKenny\'s doing his best statue impression!\nAlmost touching distance!';

  @override
  String get msgAlmostThere =>
      'You\'re SO CLOSE!\nKenny\'s right there!\nJust a few more steps!\nCan you see the orange?!\nTHE LEGEND IS NEAR!\nKenny: \'MMMPH MMPH MMPH!\'\nVictory is imminent!\nYour quest is almost complete!\nThe 14kg of glory awaits!\nStone ring spotted?\nKenny\'s doing a happy dance!\nAchievement nearly unlocked!\nThe prophecy fulfills!\nFinal approach!\nPrepare for awesomeness!';

  @override
  String get msgSoClose =>
      'RIGHT THERE!\nKENNY IS LITERALLY RIGHT THERE!\nTURN AROUND!\nYOU CAN TOUCH HIM!\nTHE MOMENT HAS COME!\nKenny: *excited plastic noises*\nGOAL IN SIGHT!\nVICTORY DANCE TIME!\nTHE LEGEND STANDS BEFORE YOU!\n14 KG OF PURE ART!\nTAKE THE PHOTO!\nBASK IN THE GLORY!\nYOU FOUND HIM!\nTHE QUEST IS COMPLETE!\nKENNY APPROVES!';

  @override
  String get msgYouMadeIt =>
      'YOU\'RE BASICALLY THERE!\nGIVE KENNY A HUG!\nACHIEVEMENT UNLOCKED: KENNY FOUND!\nYOU DID IT! YOU ACTUALLY DID IT!\nKenny: \'Mmmph!\' (Welcome!)\nThe stone ring welcomes you!\n14 kg of ABS plastic glory!\nYou found the Arctic Kenny!\nThis is the moment!\nThe mysterious statue reveals itself!\nTake ALL the photos!\nKenny appreciates your dedication!\nArctic legend status: ACHIEVED!\nYou\'re now part of the story!\nKenny\'s been waiting for you!\nThe journey was worth it!\nDon\'t forget to take a photo!\nKenny: *happy muffled sounds*\nYou made the pilgrimage!\nLEGENDARY!';
}
