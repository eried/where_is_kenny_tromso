// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Var är Kenny?';

  @override
  String get navDistance => 'Avstånd';

  @override
  String get navSounds => 'Ljud';

  @override
  String get navModel => '3D-modell';

  @override
  String get distanceTitle => 'Avstånd till Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nVar är Kenny?\nHerregud, var är Kenny?!\nKenny? KENNY!\nLetar efter den gyllene statyn...\nLyssnar efter dämpade ljud...';

  @override
  String get gpsAccuracyTitle => 'GPS-noggrannhet';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Aktuell noggrannhet: $meters meter';
  }

  @override
  String get accuracyExcellent => 'Utmärkt';

  @override
  String get accuracyGood => 'Bra';

  @override
  String get accuracyPoor => 'Svag';

  @override
  String get gpsExcellentText =>
      'Din GPS-signal är utmärkt! Avstånden är mycket exakta.';

  @override
  String get gpsGoodText =>
      'GPS-signalen är bra. Avståndet kan variera med några meter.';

  @override
  String get gpsPoorText =>
      'GPS-signalen är svag. Gå till en öppen plats för bättre noggrannhet.';

  @override
  String get compassTitle => 'Kompass';

  @override
  String compassAccuracy(String degrees) {
    return 'Kompassens noggrannhet: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Kompassens noggrannhet: okänd';

  @override
  String get compassGoodText =>
      'Bra: pilen runt avståndet pekar rakt mot Kenny.';

  @override
  String get compassCalibrateText =>
      'Inte exakt just nu. Rör telefonen i en åtta några gånger, en bit från bilar och metall.';

  @override
  String get gotIt => 'Uppfattat';

  @override
  String get errorGpsOffTitle => 'GPS är av';

  @override
  String get errorGpsOffText => 'Slå på platstjänster för att hitta Kenny';

  @override
  String get errorPermissionTitle => 'Platsåtkomst behövs';

  @override
  String get errorPermissionText =>
      'Vi behöver platsåtkomst för att hitta Kenny';

  @override
  String get errorBlockedTitle => 'Plats blockerad';

  @override
  String get errorBlockedText => 'Ge platsbehörighet i inställningarna';

  @override
  String get errorReducedTitle => 'Exakt plats behövs';

  @override
  String get errorReducedText => 'Slå på exakt plats för korrekt avstånd';

  @override
  String get actionEnableGps => 'Slå på GPS';

  @override
  String get actionGrantPermission => 'Ge behörighet';

  @override
  String get actionOpenSettings => 'Öppna inställningar';

  @override
  String get actionCheckAgain => 'Kolla igen';

  @override
  String get unitMetric => 'Metriskt';

  @override
  String get unitImperial => 'Imperiskt';

  @override
  String get accuracyLabel => 'Noggrannhet (m)';

  @override
  String get soundOn => 'Ljud PÅ';

  @override
  String get soundOff => 'Ljud AV';

  @override
  String get tooFarTitle => 'Du är för långt bort!';

  @override
  String get tooFarSubtitle => 'Kom närmare Norge';

  @override
  String get youFoundKenny => 'DU HITTADE KENNY!';

  @override
  String get cardinals => 'N,NO,O,SO,S,SV,V,NV';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny är i riktning $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Rakt fram · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Sväng höger $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Sväng vänster $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Riktning till Kenny: $caption';
  }

  @override
  String get warmer => 'Varmare!';

  @override
  String get colder => 'Kallare…';

  @override
  String get cardTitle => 'JAG HITTADE KENNY!';

  @override
  String cardVisit(String date, int count) {
    return '$date · besök nr $count';
  }

  @override
  String get takeSelfie => 'Ta selfie';

  @override
  String get share => 'Dela';

  @override
  String get close => 'Stäng';

  @override
  String get hashtagsHint =>
      'Hashtaggarna kopieras när du delar: klistra in dem i ditt inlägg';

  @override
  String shareError(String error) {
    return 'Kunde inte dela: $error';
  }

  @override
  String get shareCaption =>
      'Jag hittade Kenny på Finnlandsfjellet, Tromsø! 🧡';

  @override
  String get modelParts => 'Delar';

  @override
  String get modelWireframe => 'Trådmodell';

  @override
  String modelPrintedIn(String material) {
    return 'printad i $material';
  }

  @override
  String get aboutTitle => 'Om Kenny';

  @override
  String get revealTitle => 'Avslöja platsen?';

  @override
  String get revealBody =>
      'Är du säker på att du vill avslöja Kennys exakta plats?\n\nHalva nöjet är att hitta honom själv på Finnlandsfjellet!';

  @override
  String get keepHidden => 'Håll den hemlig';

  @override
  String get reveal => 'Avslöja';

  @override
  String get statueTitle => 'Kenny-statyn';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norge';

  @override
  String get mysteryTitle => 'Mysteriet på berget';

  @override
  String get mysteryBody =>
      'I juli 2025 upptäckte vandrare på berget Finnlandsfjellet i Tromsø, Norge, något ovanligt: en guldbronsfärgad staty i en ring av noggrant placerade stenar.\n\nAina Wikestad Sundfær (52) var ute och gick med sin hund när hon fick syn på något blankt i det öppna landskapet. Först trodde hon att det var en buddha eller en religiös figur. Men det dolda ansiktet och den karakteristiska luvan avslöjade sanningen: det var Kenny McCormick från South Park!\n\nDet mystiska fyndet blev riksnyheter och sommarens snackis i norra Norge.';

  @override
  String get artistTitle => 'Konstnären bakom statyn';

  @override
  String get artistBody =>
      'Mysteriet löstes när konstnären gav sig till känna. Erwin Ried, en chilensk mjukvaruingenjör som bor i Tromsø, hade skapat statyn.\n\nKenny fick \"komma ut\" tidigare än planerat när en lokaltidning hittade ett gammalt Reddit-inlägg om hur statyn byggdes. Inlägget väckte en oväntad kulturkrock. Amerikaner kritiserade att man ställt en staty i orörd natur, medan norrmän tog emot den med entusiasm. Vissa norrmän menade till och med att Kenny \"beriker naturen\" (berikar naturen) och ger fjällandskapet karaktär.\n\nPå frågan varför just Kenny svarade Erwin:\n\"South Park är min favoritserie! Jag tycker att Kenny och Tromsø passar bra ihop. Han kommer att älska snön, norrskenet (nordlys) och mycket mer.\"\n\nTillsammans med sin vän Cristophe Dierick bar Erwin den 14 kg tunga Kenny-skulpturen upp på Finnlandsfjellet.';

  @override
  String get creationTitle => 'Skapelsen';

  @override
  String get creationBody =>
      'Det här är ingen vanlig staty. Den är ett verk av kärlek och ingenjörskonst:\n\n• 14 kilo ABS-plast\n• 3D-printad under två veckor\n• Printad i flera delar\n• Otaliga timmar av montering och limning\n• Väderbeständig konstruktion\n• Buren upp på berget av två personer\n\nStatyn är gjord för att tåla det tuffa arktiska klimatet. Från iskalla vintrar till somrar med midnattssol.\n\nSe avsnittet Tack nedan för detaljer om 3D-modellen och printningen.';

  @override
  String get locationTitle => 'Platsen';

  @override
  String get revealLocation => 'Avslöja platsen';

  @override
  String get kennysLocation => 'Kennys plats';

  @override
  String get latitude => 'Latitud';

  @override
  String get longitude => 'Longitud';

  @override
  String get altitude => 'Höjd';

  @override
  String altitudeValue(String meters) {
    return '$meters meter';
  }

  @override
  String get tapToOpenMaps => 'Tryck för att öppna i Kartor';

  @override
  String get officialTitle => 'Officiellt svar';

  @override
  String get officialBody =>
      'Henrik Romsaas, friluftsrådgivare i Tromsø kommun, sa till tidningen Nordlys:\n\n\"Kenny har inte tillstånd att \'bo\' på Finnlandsfjellet. Men så länge den inte förorenar, inte utgör någon fara för andra och inte står i vägen, tycker jag att den kan få stå kvar tills någon bestämmer något annat.\"';

  @override
  String get whyTitle => 'Varför Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick är känd för sitt dämpade tal (på grund av luvan), sin olyckliga vana att dö i nästan varje avsnitt och sin odödliga replik: \"Oh my God, they killed Kenny! You bastard!\"\n\nValet av Kenny står för humor, motståndskraft och den oväntade glädjen i att hitta något absurt på en vacker, avlägsen plats.';

  @override
  String get newsTitle => 'I nyheterna';

  @override
  String get tagTitle => 'Tagga Kenny online';

  @override
  String get hashtagsCopied => 'Hashtaggar kopierade!';

  @override
  String get tapToCopyHashtags => 'Tryck för att kopiera alla hashtaggar';

  @override
  String get visitTitle => 'Besök Kenny';

  @override
  String get visitBody =>
      'Kenny väntar på dig! Oavsett om du är South Park-fan, vandringsentusiast eller gillar kreativa konstinstallationer är turen till Kenny värd det.\n\nGlöm inte att:\n• Ta ett foto med Kenny\n• Respektera stenringen\n• Inte lämna några spår (förutom fotspår)\n• Dela ditt besök online!';

  @override
  String get creditsTitle => 'Tack';

  @override
  String get creditAppStatue => 'App & staty';

  @override
  String get credit3dModel => '3D-modell';

  @override
  String get creditPrintedOn => 'Printad på';

  @override
  String get creditSounds => 'Ljudeffekter';

  @override
  String get disclaimerTitle => 'ANSVARSFRISKRIVNING';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick och alla relaterade figurer och element är varumärken som tillhör Comedy Central / Paramount Global.\n\nDetta är ett inofficiellt fanprojekt. Varken denna app eller dess skapare har någon anknytning till, något tillstånd från eller något stöd från Comedy Central, Paramount, South Park Studios, Matt Stone eller Trey Parker.\n\nProjektet är gjort med kärlek och respekt för serien. Inget intrång i upphovsrätten är avsett.';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get privacySettings => 'Integritetsinställningar';

  @override
  String get msgTooFar =>
      'Kenny väntar på dig i Tromsø, Norge!\nDags att boka ett flyg till Arktis!\nNorge ringer... svarar du?\nKenny kan inte ens se dig härifrån.\nDu är så långt bort att Kenny tror att du är en myt.\nPlot twist: du måste faktiskt åka dit.\nGPS:en säger: \'Menar du allvar?\'\nKenny: \'Jag väntar väl här... för evigt, antar jag.\'\nDu kan gå dit, men jag skulle inte rekommendera det.\nKenny börjar frysa av att vänta på dig.';

  @override
  String get msgVeryFar =>
      'Fortfarande ganska långt, men du försöker i alla fall!\nDu är i trakterna av Norge, kanske?\nKenny anar nästan din närvaro... nej, inte riktigt.\nEn maratonlöpare hade varit trött vid det här laget.\nHar du funderat på teleportering?\nEn naturskön bilresa väntar!\nVarmare... fast geografiskt sett kallare.\nKenny: \'Kommer det någon? Hallå?\'\nEn resa på tusen mil börjar med... många fler mil.\nPacka lite snacks, det här tar ett tag.';

  @override
  String get msgFar =>
      'Lång väg kvar, men det är värt det!\nFortsätt, du kommer fram till slut!\nKenny står där uppe någonstans och väntar...\nPerfekt avstånd för ett äventyr!\nTa en fika, du har en bit kvar.\nDen arktiska vinden ropar ditt namn!\nKenny: \'Jag kan vänta. Jag är gjord av plast.\'\nDu är på rätt spår!\nBara några kullar till... och berg... och fjordar.\nDet är det här benen är till för!\nEn rejäl vandring har aldrig skadat någon.\nKenny övar på sina poser inför din ankomst.\nUtsikten blir värd det!\nÄventyrsläge: AKTIVERAT';

  @override
  String get msgMediumFar =>
      'Nu händer det grejer!\nKenny börjar bli taggad!\nInte illa! Fortsätt så!\nDu kan jogga hit på... ett tag.\nFjällluften närmar sig!\nKenny: \'Jag tror jag hör fotsteg!\'\nDu gör framsteg, mästarn!\nStatyn väntar på sin besökare!\nEn rask promenad... på några timmar.\nKenny putsar sin luva åt dig!\nDu är officiellt \'i området\'!\nLokal GPS: \'Varmare!\'\nKenny kan nästan känna doften av din beslutsamhet.\nNedräkningen har börjat!';

  @override
  String get msgGettingCloser =>
      'Varmare...\nKenny känner en störning i Kraften!\nDu är i grannskapet!\nInte långt kvar nu, fortsätt!\nSista sträckan närmar sig!\nKenny: \'Mmmph mmph!\' (Det betyder pepp)\nDu kan spurta hit! Gör det inte, men du kan.\nNästan inom ropavstånd!\nBerget är precis där!\nKenny gör en liten dans!\nDu kan nästan känna de 14 kilona ABS-plast!\nNu blir det på riktigt!\nLegenden väntar!\nSlutbossens territorium!\nKenny blir nervös av förväntan!\nDitt uppdrag är nästan slutfört!';

  @override
  String get msgPrettyClose =>
      'Så nära! Kenny är i närheten!\nNi är praktiskt taget grannar nu!\nBara en kort promenad bort!\nKenny: \'Jag hör din telefon!\'\nDen orange parkasen är nära...\nDu kanske ser ett guldskimmer!\nSnart dags för selfie!\nKenny förbereder sin bästa pose!\nStenringen väntar!\nPrecis bakom den där kullen... kanske.\nVilket arktiskt träningspass!\nKennys hjärta skulle rusa om han hade ett!\nÖgonblicket närmar sig!\nKolla kamerans batteri!\nDu är på sista sträckan!';

  @override
  String get msgVeryClose =>
      'Titta dig omkring, Kenny är nära!\nKenny ser dig nog redan!\nDags att börja leta!\nDen orange figuren väntar!\nDu är i princip framme!\nKenny: \'Här borta!\'\nSer du stenarna?\nDen heliga marken är nära!\nFotoläge närmar sig!\nKenny vinkar! (Inte egentligen, han är av plast)\nHåll utkik efter orange!\nMysteriet avslöjas!\nDu skriver historia!\nStatyn är inom räckhåll!\nKenny gör sin bästa statyimitation!\nNästan så du kan nudda honom!';

  @override
  String get msgAlmostThere =>
      'Du är SÅ NÄRA!\nKenny är precis där!\nBara några steg till!\nSer du det orange?!\nLEGENDEN ÄR NÄRA!\nKenny: \'MMMPH MMPH MMPH!\'\nSegern är nära!\nDitt uppdrag är nästan klart!\n14 kilo ära väntar!\nStenringen i sikte?\nKenny gör en glädjedans!\nPrestation nästan upplåst!\nProfetian uppfylls!\nSlutinflygning!\nGör dig redo för något grymt!';

  @override
  String get msgSoClose =>
      'DÄR ÄR HAN!\nKENNY ÄR BOKSTAVLIGEN PRECIS DÄR!\nVÄND DIG OM!\nDU KAN RÖRA VID HONOM!\nÖGONBLICKET ÄR HÄR!\nKenny: *upphetsade plastljud*\nMÅLET I SIKTE!\nDAGS FÖR SEGERDANS!\nLEGENDEN STÅR FRAMFÖR DIG!\n14 KILO REN KONST!\nTA FOTOT!\nSOLA DIG I ÄRAN!\nDU HITTADE HONOM!\nUPPDRAGET ÄR SLUTFÖRT!\nKENNY GODKÄNNER!';

  @override
  String get msgYouMadeIt =>
      'DU ÄR I PRINCIP FRAMME!\nGE KENNY EN KRAM!\nPRESTATION UPPLÅST: KENNY HITTAD!\nDU KLARADE DET! DU KLARADE DET PÅ RIKTIGT!\nKenny: \'Mmmph!\' (Välkommen!)\nStenringen välkomnar dig!\n14 kilo strålande ABS-plast!\nDu hittade den arktiska Kenny!\nDet här är ögonblicket!\nDen mystiska statyn avslöjar sig!\nTa ALLA foton!\nKenny uppskattar ditt engagemang!\nStatus som arktisk legend: UPPNÅDD!\nNu är du en del av historien!\nKenny har väntat på dig!\nResan var värd det!\nGlöm inte att ta ett foto!\nKenny: *glada dämpade ljud*\nDu har fullbordat pilgrimsfärden!\nLEGENDARISKT!';
}
