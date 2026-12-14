// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Waar is Kenny?';

  @override
  String get navDistance => 'Afstand';

  @override
  String get navSounds => 'Geluiden';

  @override
  String get navModel => '3D-model';

  @override
  String get distanceTitle => 'Afstand tot Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nWaar is Kenny?\nO mijn god, waar is Kenny?!\nKenny? KENNY!\nOp zoek naar het gouden beeld...\nZoeken naar gedempte geluiden...';

  @override
  String get gpsAccuracyTitle => 'GPS-nauwkeurigheid';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Huidige nauwkeurigheid: $meters meter';
  }

  @override
  String get accuracyExcellent => 'Uitstekend';

  @override
  String get accuracyGood => 'Goed';

  @override
  String get accuracyPoor => 'Zwak';

  @override
  String get gpsExcellentText =>
      'Je GPS-signaal is uitstekend! De afstanden zijn heel nauwkeurig.';

  @override
  String get gpsGoodText =>
      'Het GPS-signaal is goed. De afstand kan een paar meter afwijken.';

  @override
  String get gpsPoorText =>
      'Het GPS-signaal is zwak. Ga naar een open plek voor meer nauwkeurigheid.';

  @override
  String get compassTitle => 'Kompas';

  @override
  String compassAccuracy(String degrees) {
    return 'Nauwkeurigheid kompas: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Nauwkeurigheid kompas: onbekend';

  @override
  String get compassGoodText =>
      'Goed: de pijl rond de afstand wijst recht naar Kenny.';

  @override
  String get compassCalibrateText =>
      'Nu niet nauwkeurig. Beweeg je telefoon een paar keer in een achtje, uit de buurt van auto\'s en metaal.';

  @override
  String get gotIt => 'Begrepen';

  @override
  String get errorGpsOffTitle => 'GPS staat uit';

  @override
  String get errorGpsOffText => 'Zet locatie aan om Kenny te vinden';

  @override
  String get errorPermissionTitle => 'Locatietoegang nodig';

  @override
  String get errorPermissionText =>
      'We hebben locatietoegang nodig om Kenny te vinden';

  @override
  String get errorBlockedTitle => 'Locatie geblokkeerd';

  @override
  String get errorBlockedText => 'Geef locatietoestemming in de instellingen';

  @override
  String get errorReducedTitle => 'Precieze locatie nodig';

  @override
  String get errorReducedText =>
      'Zet precieze locatie aan voor een nauwkeurige afstand';

  @override
  String get actionEnableGps => 'GPS aanzetten';

  @override
  String get actionGrantPermission => 'Toestemming geven';

  @override
  String get actionOpenSettings => 'Instellingen openen';

  @override
  String get actionCheckAgain => 'Opnieuw controleren';

  @override
  String get unitMetric => 'Metrisch';

  @override
  String get unitImperial => 'Imperiaal';

  @override
  String get accuracyLabel => 'Nauwkeurigheid (m)';

  @override
  String get soundOn => 'Geluid AAN';

  @override
  String get soundOff => 'Geluid UIT';

  @override
  String get tooFarTitle => 'Je bent te ver weg!';

  @override
  String get tooFarSubtitle => 'Kom dichter bij Noorwegen';

  @override
  String get youFoundKenny => 'JE HEBT KENNY GEVONDEN!';

  @override
  String get cardinals => 'N,NO,O,ZO,Z,ZW,W,NW';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny is richting $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Rechtdoor · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Draai $degrees° naar rechts · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Draai $degrees° naar links · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Richting naar Kenny: $caption';
  }

  @override
  String get warmer => 'Warmer!';

  @override
  String get colder => 'Kouder…';

  @override
  String get cardTitle => 'IK HEB KENNY GEVONDEN!';

  @override
  String cardVisit(String date, int count) {
    return '$date · bezoek #$count';
  }

  @override
  String get takeSelfie => 'Selfie maken';

  @override
  String get share => 'Delen';

  @override
  String get close => 'Sluiten';

  @override
  String get hashtagsHint =>
      'Hashtags worden gekopieerd als je deelt: plak ze in je bericht';

  @override
  String shareError(String error) {
    return 'Delen mislukt: $error';
  }

  @override
  String get shareCaption =>
      'Ik heb Kenny gevonden op Finnlandsfjellet, Tromsø! 🧡';

  @override
  String get modelParts => 'Onderdelen';

  @override
  String get modelWireframe => 'Draadmodel';

  @override
  String modelPrintedIn(String material) {
    return 'geprint in $material';
  }

  @override
  String get aboutTitle => 'Over Kenny';

  @override
  String get revealTitle => 'Locatie onthullen?';

  @override
  String get revealBody =>
      'Weet je zeker dat je de exacte locatie van Kenny wilt onthullen?\n\nDe helft van de lol is hem zelf vinden op Finnlandsfjellet!';

  @override
  String get keepHidden => 'Geheim houden';

  @override
  String get reveal => 'Onthullen';

  @override
  String get statueTitle => 'Het Kenny-beeld';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Noorwegen';

  @override
  String get mysteryTitle => 'Het mysterie op de berg';

  @override
  String get mysteryBody =>
      'In juli 2025 ontdekten wandelaars op de berg Finnlandsfjellet in Tromsø, Noorwegen, iets ongewoons: een goudbronzen beeld in een kring van zorgvuldig gelegde stenen.\n\nAina Wikestad Sundfær (52) was aan het wandelen met haar hond toen ze iets glimmends zag in het open landschap. Eerst dacht ze dat het een boeddha of een religieus beeld was. Maar het verborgen gezicht en de kenmerkende capuchon verraadden de waarheid: het was Kenny McCormick uit South Park!\n\nDe mysterieuze verschijning haalde het landelijke nieuws en werd dé zomerhit van Noord-Noorwegen.';

  @override
  String get artistTitle => 'De kunstenaar achter het beeld';

  @override
  String get artistBody =>
      'Het mysterie werd opgelost toen de maker zich meldde. Erwin Ried, een Chileense software-engineer die in Tromsø woont, had het beeld gemaakt.\n\nKenny moest eerder dan gepland \"uit de kast komen\" toen een lokale krant een oude Reddit-post over de bouw van het beeld ontdekte. De post zorgde voor een onverwachte culturele kloof. Amerikanen hadden kritiek op een beeld in de ongerepte natuur, terwijl Noren het enthousiast omarmden. Sommige Noren vonden zelfs dat Kenny \"beriker naturen\" (de natuur verrijkt) en het berglandschap karakter geeft.\n\nOp de vraag waarom Kenny, legde Erwin uit:\n\"South Park is mijn favoriete serie! Ik vind dat Kenny en Tromsø goed bij elkaar passen. Hij gaat genieten van de sneeuw, het noorderlicht (nordlys) en nog veel meer.\"\n\nSamen met zijn vriend Cristophe Dierick droeg Erwin het Kenny-beeld van 14 kg de Finnlandsfjellet op.';

  @override
  String get creationTitle => 'Hoe het gemaakt is';

  @override
  String get creationBody =>
      'Dit is niet zomaar een beeld. Het is een werk van liefde en techniek:\n\n• 14 kilo ABS-plastic\n• In twee weken 3D-geprint\n• Geprint in meerdere delen\n• Talloze uren in elkaar zetten en lijmen\n• Weerbestendige constructie\n• Door twee mensen de berg op gedragen\n\nHet beeld is ontworpen om het ruige arctische klimaat te doorstaan. Van ijskoude winters tot zomers met middernachtzon.\n\nZie het onderdeel Credits hieronder voor details over het 3D-model en het printen.';

  @override
  String get locationTitle => 'De locatie';

  @override
  String get revealLocation => 'Locatie onthullen';

  @override
  String get kennysLocation => 'Kenny\'s locatie';

  @override
  String get latitude => 'Breedtegraad';

  @override
  String get longitude => 'Lengtegraad';

  @override
  String get altitude => 'Hoogte';

  @override
  String altitudeValue(String meters) {
    return '$meters meter';
  }

  @override
  String get tapToOpenMaps => 'Tik om te openen in Kaarten';

  @override
  String get officialTitle => 'Officiële reactie';

  @override
  String get officialBody =>
      'Henrik Romsaas, adviseur buitenrecreatie bij de gemeente Tromsø, vertelde aan de krant Nordlys:\n\n\"Kenny heeft geen toestemming om op Finnlandsfjellet te \'wonen\'. Maar zolang het geen vervuiling veroorzaakt, geen gevaar vormt voor anderen en de doorgang niet belemmert, denk ik dat het daar gewoon mag blijven staan tot iemand anders beslist.\"';

  @override
  String get whyTitle => 'Waarom Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick staat bekend om zijn gedempte praten (door zijn capuchon), zijn ongelukkige neiging om in bijna elke aflevering dood te gaan, en zijn onsterfelijke catchphrase: \"Oh my God, they killed Kenny! You bastard!\"\n\nDe keuze voor Kenny staat voor humor, veerkracht en de onverwachte vreugde van iets absurds vinden op een prachtige, afgelegen plek.';

  @override
  String get newsTitle => 'In het nieuws';

  @override
  String get tagTitle => 'Tag Kenny online';

  @override
  String get hashtagsCopied => 'Hashtags gekopieerd naar klembord!';

  @override
  String get tapToCopyHashtags => 'Tik om alle hashtags te kopiëren';

  @override
  String get visitTitle => 'Bezoek Kenny';

  @override
  String get visitBody =>
      'Kenny wacht op je! Of je nu fan bent van South Park, een fervent wandelaar of iemand die houdt van creatieve kunstinstallaties: de tocht naar Kenny is het waard.\n\nVergeet niet om:\n• Een foto te maken met Kenny\n• De stenen kring te respecteren\n• Geen sporen achter te laten (behalve voetafdrukken)\n• Je bezoek online te delen!';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditAppStatue => 'App & beeld';

  @override
  String get credit3dModel => '3D-model';

  @override
  String get creditPrintedOn => 'Geprint op';

  @override
  String get creditSounds => 'Geluidseffecten';

  @override
  String get disclaimerTitle => 'DISCLAIMER';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick en alle bijbehorende personages en elementen zijn handelsmerken van Comedy Central / Paramount Global.\n\nDit is een onofficieel fanproject. Noch deze app noch de maker ervan is op enige wijze verbonden aan, geautoriseerd door of goedgekeurd door Comedy Central, Paramount, South Park Studios, Matt Stone of Trey Parker.\n\nDit project is gemaakt met liefde en respect voor de serie. Er is geen inbreuk op auteursrechten bedoeld.';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get privacySettings => 'Privacy-instellingen';

  @override
  String get msgTooFar =>
      'Kenny wacht op je in Tromsø, Noorwegen!\nTijd om een vlucht naar het Noordpoolgebied te boeken!\nNoorwegen belt... neem je op?\nKenny kan je van hieruit niet eens zien.\nJe bent zo ver weg, Kenny denkt dat je een fabeltje bent.\nPlottwist: je moet er echt naartoe reizen.\nGPS zegt: \'Meen je dit nou?\'\nKenny: \'Ik wacht hier wel... voor altijd, denk ik.\'\nLopen kan, maar ik zou het niet aanraden.\nKenny krijgt het koud van al dat wachten.';

  @override
  String get msgVeryFar =>
      'Nog best ver, maar je doet in elk geval je best!\nJe bent ergens in de buurt van Noorwegen, misschien?\nKenny voelt je aanwezigheid bijna... niet echt.\nMarathonlopers zouden nu wel moe zijn.\nAl eens aan teleporteren gedacht?\nEr wacht een prachtige rit op je!\nWarmer... nou ja, geografisch eigenlijk kouder.\nKenny: \'Komt er iemand? Hallo?\'\nEen reis van duizend kilometer begint met... nog veel meer kilometers.\nNeem wat snacks mee, dit gaat even duren.';

  @override
  String get msgFar =>
      'Nog een heel eind, maar het is het waard!\nDoorgaan, je komt er uiteindelijk wel!\nKenny staat daar ergens te wachten...\nPerfecte afstand voor een avontuur!\nPak een koffie, je hebt nog een flink stuk te gaan.\nDe poolwind roept je naam!\nKenny: \'Ik kan wachten. Ik ben van plastic.\'\nJe bent op de goede weg!\nNog maar een paar heuvels... en bergen... en fjorden.\nDaar zijn benen voor!\nEen flinke wandeling heeft nog nooit iemand kwaad gedaan.\nKenny oefent zijn poses voor als je aankomt.\nHet uitzicht maakt alles goed!\nAvonturenmodus: GEACTIVEERD';

  @override
  String get msgMediumFar =>
      'Nu schiet het op!\nKenny begint er zin in te krijgen!\nNiet slecht! Ga zo door!\nJoggen kan ook... duurt alleen even.\nDe berglucht komt dichterbij!\nKenny: \'Ik geloof dat ik voetstappen hoor!\'\nJe boekt vooruitgang, kampioen!\nHet beeld wacht op zijn bezoeker!\nEen stevige wandeling... van een paar uur.\nKenny poetst zijn capuchon voor je op!\nJe bent officieel \'in de buurt\'!\nLokale GPS: \'Warmer!\'\nKenny ruikt je vastberadenheid bijna.\nHet aftellen is begonnen!';

  @override
  String get msgGettingCloser =>
      'Warmer...\nKenny voelt een verstoring in de Force!\nJe bent in de buurt!\nNiet ver meer, doorgaan!\nDe laatste etappe komt eraan!\nKenny: \'Mmmph mmph!\' (Dat is enthousiasme)\nSprinten kan! Niet doen, maar het kan.\nBijna op roepafstand!\nDe berg ligt recht voor je!\nKenny doet een dansje!\nJe voelt die 14 kg ABS-plastic al bijna!\nNu wordt het echt!\nDe legende wacht!\nEindbaas-terrein!\nKenny wordt zenuwachtig van de spanning!\nJe queeste is bijna voltooid!';

  @override
  String get msgPrettyClose =>
      'Zo dichtbij! Kenny is in de buurt!\nJullie zijn nu praktisch buren!\nNog maar een klein stukje lopen!\nKenny: \'Ik hoor je telefoon!\'\nDe oranje parka is dichtbij...\nMisschien zie je al iets goud glinsteren!\nBijna tijd voor een selfie!\nKenny zet zijn beste pose klaar!\nDe stenen kring wacht!\nNet over die heuvel... misschien.\nWat een arctische workout!\nKenny\'s hart zou sneller kloppen als hij er één had!\nHet moment komt eraan!\nCheck de batterij van je camera!\nJe zit in de laatste etappe!';

  @override
  String get msgVeryClose =>
      'Kijk om je heen, Kenny is dichtbij!\nKenny kan je waarschijnlijk al zien!\nTijd om te gaan zoeken!\nDe oranje figuur wacht!\nJe bent er zo goed als!\nKenny: \'Hier ben ik!\'\nZie je de stenen al?\nDe heilige grond is nabij!\nFotomoment in aantocht!\nKenny zwaait! (Niet echt, hij is van plastic)\nOgen open voor oranje!\nHet mysterie ontrafelt zich!\nJe schrijft geschiedenis!\nHet beeld is binnen handbereik!\nKenny doet zijn beste standbeeld-imitatie!\nBijna binnen aanraakafstand!';

  @override
  String get msgAlmostThere =>
      'Je bent ZO DICHTBIJ!\nKenny staat daar!\nNog een paar stappen!\nZie je het oranje?!\nDE LEGENDE IS NABIJ!\nKenny: \'MMMPH MMPH MMPH!\'\nDe overwinning is nabij!\nJe queeste is bijna voltooid!\nDe 14 kg glorie wacht!\nStenen kring gespot?\nKenny doet een vreugdedansje!\nPrestatie bijna ontgrendeld!\nDe profetie komt uit!\nDe laatste loodjes!\nBereid je voor op iets geweldigs!';

  @override
  String get msgSoClose =>
      'DAAR!\nKENNY STAAT LETTERLIJK DAAR!\nDRAAI JE OM!\nJE KUNT HEM AANRAKEN!\nHET MOMENT IS DAAR!\nKenny: *opgewonden plasticgeluiden*\nDOEL IN ZICHT!\nTIJD VOOR EEN OVERWINNINGSDANS!\nDE LEGENDE STAAT VOOR JE!\n14 KG PURE KUNST!\nMAAK DIE FOTO!\nGENIET VAN DE GLORIE!\nJE HEBT HEM GEVONDEN!\nQUEESTE VOLTOOID!\nKENNY KEURT HET GOED!';

  @override
  String get msgYouMadeIt =>
      'JE BENT ER ZO GOED ALS!\nGEEF KENNY EEN KNUFFEL!\nPRESTATIE ONTGRENDELD: KENNY GEVONDEN!\nJE HEBT HET GEFLIKT! ECHT WAAR!\nKenny: \'Mmmph!\' (Welkom!)\nDe stenen kring heet je welkom!\n14 kg glorieus ABS-plastic!\nJe hebt de arctische Kenny gevonden!\nDit is het moment!\nHet mysterieuze beeld onthult zich!\nMaak ALLE foto\'s!\nKenny waardeert je toewijding!\nStatus arctische legende: BEHAALD!\nJe bent nu deel van het verhaal!\nKenny heeft op je gewacht!\nDe reis was het waard!\nVergeet geen foto te maken!\nKenny: *blije gedempte geluiden*\nJe hebt de pelgrimstocht volbracht!\nLEGENDARISCH!';
}
