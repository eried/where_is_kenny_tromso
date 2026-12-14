// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Hvor er Kenny?';

  @override
  String get navDistance => 'Avstand';

  @override
  String get navSounds => 'Lyder';

  @override
  String get navModel => '3D-modell';

  @override
  String get distanceTitle => 'Avstand til Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nHvor er Kenny?\nHerregud, hvor er Kenny?!\nKenny? KENNY!\nLeter etter gullstatuen...\nLytter etter dempede lyder...';

  @override
  String get gpsAccuracyTitle => 'GPS-nøyaktighet';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Nåværende nøyaktighet: $meters meter';
  }

  @override
  String get accuracyExcellent => 'Utmerket';

  @override
  String get accuracyGood => 'God';

  @override
  String get accuracyPoor => 'Dårlig';

  @override
  String get gpsExcellentText =>
      'GPS-signalet ditt er utmerket! Avstanden er svært nøyaktig.';

  @override
  String get gpsGoodText =>
      'GPS-signalet er godt. Avstanden kan avvike med noen meter.';

  @override
  String get gpsPoorText =>
      'GPS-signalet er svakt. Prøv å gå til et åpent område for bedre nøyaktighet.';

  @override
  String get compassTitle => 'Kompass';

  @override
  String compassAccuracy(String degrees) {
    return 'Kompassnøyaktighet: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Kompassnøyaktighet: ukjent';

  @override
  String get compassGoodText =>
      'Bra: Pilen rundt avstanden peker rett mot Kenny.';

  @override
  String get compassCalibrateText =>
      'Ikke presist akkurat nå. Beveg telefonen i et åttetall noen ganger, unna biler og metall.';

  @override
  String get gotIt => 'Skjønner';

  @override
  String get errorGpsOffTitle => 'GPS er av';

  @override
  String get errorGpsOffText => 'Slå på posisjon for å finne Kenny';

  @override
  String get errorPermissionTitle => 'Trenger posisjonstilgang';

  @override
  String get errorPermissionText =>
      'Vi trenger tilgang til posisjonen din for å finne Kenny';

  @override
  String get errorBlockedTitle => 'Posisjon blokkert';

  @override
  String get errorBlockedText => 'Gi posisjonstillatelse i innstillingene';

  @override
  String get errorReducedTitle => 'Trenger presis posisjon';

  @override
  String get errorReducedText => 'Slå på presis posisjon for nøyaktig avstand';

  @override
  String get actionEnableGps => 'Slå på GPS';

  @override
  String get actionGrantPermission => 'Gi tillatelse';

  @override
  String get actionOpenSettings => 'Åpne innstillinger';

  @override
  String get actionCheckAgain => 'Sjekk igjen';

  @override
  String get unitMetric => 'Metrisk';

  @override
  String get unitImperial => 'Imperisk';

  @override
  String get accuracyLabel => 'Nøyaktighet (m)';

  @override
  String get soundOn => 'Lyd PÅ';

  @override
  String get soundOff => 'Lyd AV';

  @override
  String get tooFarTitle => 'Du er altfor langt unna!';

  @override
  String get tooFarSubtitle => 'Kom nærmere Norge';

  @override
  String get youFoundKenny => 'DU FANT KENNY!';

  @override
  String get cardinals => 'N,NØ,Ø,SØ,S,SV,V,NV';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny er i retning $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Rett fram · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Drei $degrees° til høyre · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Drei $degrees° til venstre · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Retning til Kenny: $caption';
  }

  @override
  String get warmer => 'Varmere!';

  @override
  String get colder => 'Kaldere…';

  @override
  String get cardTitle => 'JEG FANT KENNY!';

  @override
  String cardVisit(String date, int count) {
    return '$date · besøk nr. $count';
  }

  @override
  String get takeSelfie => 'Ta selfie';

  @override
  String get share => 'Del';

  @override
  String get close => 'Lukk';

  @override
  String get hashtagsHint =>
      'Emneknaggene kopieres når du deler: lim dem inn i innlegget';

  @override
  String shareError(String error) {
    return 'Kunne ikke dele: $error';
  }

  @override
  String get shareCaption => 'Jeg fant Kenny på Finnlandsfjellet, Tromsø! 🧡';

  @override
  String get modelParts => 'Deler';

  @override
  String get modelWireframe => 'Trådmodell';

  @override
  String modelPrintedIn(String material) {
    return 'printet i $material';
  }

  @override
  String get aboutTitle => 'Om Kenny';

  @override
  String get revealTitle => 'Avsløre plasseringen?';

  @override
  String get revealBody =>
      'Er du sikker på at du vil avsløre nøyaktig hvor Kenny står?\n\nHalve moroa er å finne ham selv på Finnlandsfjellet!';

  @override
  String get keepHidden => 'Hold det hemmelig';

  @override
  String get reveal => 'Avslør';

  @override
  String get statueTitle => 'Kenny-statuen';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norge';

  @override
  String get mysteryTitle => 'Mysteriet på fjellet';

  @override
  String get mysteryBody =>
      'I juli 2025 oppdaget turgåere på Finnlandsfjellet i Tromsø noe uvanlig: en gyllen bronsestatue i en ring av nøye lagte steiner.\n\nAina Wikestad Sundfær (52) var på tur med hunden sin da hun fikk øye på noe skinnende i det åpne landskapet. Først trodde hun det var en Buddha eller en religiøs figur. Men det skjulte ansiktet og den karakteristiske hetta avslørte sannheten. Det var Kenny McCormick fra South Park!\n\nDet mystiske funnet ble riksnyheter og en sommersensasjon i Nord-Norge.';

  @override
  String get artistTitle => 'Kunstneren bak statuen';

  @override
  String get artistBody =>
      'Mysteriet ble løst da kunstneren stod fram. Erwin Ried, en chilensk programvareingeniør bosatt i Tromsø, hadde laget statuen.\n\nKenny måtte «komme ut» tidligere enn planlagt da en lokalavis fant et gammelt Reddit-innlegg om hvordan statuen ble laget. Innlegget skapte et uventet kulturelt skille. Amerikanere kritiserte at en statue ble satt i uberørt natur, mens nordmenn tok den imot med begeistring. Noen mente til og med at Kenny «beriker naturen» og gir fjellandskapet litt ekstra karakter.\n\nPå spørsmål om hvorfor akkurat Kenny, forklarte Erwin:\n«South Park er favorittserien min! Jeg føler at Kenny og Tromsø passer godt sammen. Han kommer til å elske snøen, nordlys og mye mer.»\n\nSammen med kompisen Cristophe Dierick bar Erwin den 14 kg tunge Kenny-skulpturen opp på Finnlandsfjellet.';

  @override
  String get creationTitle => 'Skapelsen';

  @override
  String get creationBody =>
      'Dette er ikke en hvilken som helst statue. Den er laget med kjærlighet og ingeniørkunst:\n\n• 14 kilo ABS-plast\n• 3D-printet over to uker\n• Printet i flere deler\n• Utallige timer med montering og liming\n• Værbestandig konstruksjon\n• Båret opp på fjellet av to personer\n\nStatuen er laget for å tåle tøffe arktiske forhold. Fra iskalde vintre til somre med midnattssol.\n\nSe Kreditering nedenfor for detaljer om 3D-modellen og printingen.';

  @override
  String get locationTitle => 'Plasseringen';

  @override
  String get revealLocation => 'Avslør plasseringen';

  @override
  String get kennysLocation => 'Kennys plassering';

  @override
  String get latitude => 'Breddegrad';

  @override
  String get longitude => 'Lengdegrad';

  @override
  String get altitude => 'Høyde';

  @override
  String altitudeValue(String meters) {
    return '$meters meter';
  }

  @override
  String get tapToOpenMaps => 'Trykk for å åpne i Kart';

  @override
  String get officialTitle => 'Offisielt svar';

  @override
  String get officialBody =>
      'Henrik Romsaas, friluftslivsrådgiver i Tromsø kommune, sa til avisen Nordlys:\n\n«Kenny har ikke tillatelse til å \'bo\' på Finnlandsfjellet. Men så lenge den ikke forurenser, ikke er til fare for andre eller hindrer ferdsel, tenker jeg at den bare kan stå der til noen bestemmer noe annet.»';

  @override
  String get whyTitle => 'Hvorfor Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick er kjent for den dempede stemmen sin (takket være hetta), den uheldige vanen med å dø i nesten hver episode, og det udødelige slagordet: \"Oh my God, they killed Kenny! You bastard!\"\n\nValget av Kenny står for humor, seighet og den uventede gleden ved å finne noe absurd på et vakkert og avsides sted.';

  @override
  String get newsTitle => 'I media';

  @override
  String get tagTitle => 'Tagg Kenny på nett';

  @override
  String get hashtagsCopied => 'Emneknagger kopiert!';

  @override
  String get tapToCopyHashtags => 'Trykk for å kopiere alle emneknagger';

  @override
  String get visitTitle => 'Besøk Kenny';

  @override
  String get visitBody =>
      'Kenny venter på deg! Enten du er South Park-fan, turentusiast eller bare liker kreativ kunst, er turen opp til Kenny verdt det.\n\nIkke glem å:\n• Ta et bilde med Kenny\n• Respektere steinringen\n• Ikke etterlate spor (bortsett fra fotspor)\n• Dele besøket ditt på nett!';

  @override
  String get creditsTitle => 'Kreditering';

  @override
  String get creditAppStatue => 'App og statue';

  @override
  String get credit3dModel => '3D-modell';

  @override
  String get creditPrintedOn => 'Printet på';

  @override
  String get creditSounds => 'Lydeffekter';

  @override
  String get disclaimerTitle => 'ANSVARSFRASKRIVELSE';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick og alle tilhørende figurer og elementer er varemerker for Comedy Central / Paramount Global.\n\nDette er et uoffisielt fanprosjekt. Verken denne appen eller skaperen har noen tilknytning til, autorisasjon fra eller støtte fra Comedy Central, Paramount, South Park Studios, Matt Stone eller Trey Parker.\n\nProsjektet er laget med kjærlighet og respekt for serien. Det er ikke ment som noe brudd på opphavsretten.';

  @override
  String get privacyPolicy => 'Personvernerklæring';

  @override
  String get privacySettings => 'Personverninnstillinger';

  @override
  String get msgTooFar =>
      'Kenny venter på deg i Tromsø, Norge!\nPå tide å bestille fly til Arktis!\nNorge ringer... tar du telefonen?\nKenny ser deg ikke engang herfra.\nDu er så langt unna at Kenny tror du er en myte.\nPlot twist: du må faktisk reise dit.\nGPS-en sier: «Seriøst nå?»\nKenny: «Jeg venter bare her... for alltid, da.»\nDu kan gå, men jeg anbefaler det ikke.\nKenny begynner å fryse mens han venter.';

  @override
  String get msgVeryFar =>
      'Fortsatt et godt stykke, men du prøver i hvert fall!\nDu er kanskje i nærheten av Norge?\nKenny kan nesten fornemme deg... nei, egentlig ikke.\nMaratonløpere hadde vært slitne nå.\nHar du vurdert teleportering?\nEn flott kjøretur venter!\nDet blir varmere... eller, geografisk sett kaldere.\nKenny: «Kommer det noen? Hallo?»\nDen lengste reisen starter med ett skritt... og mange, mange mil.\nPakk matpakke, dette tar sin tid.';

  @override
  String get msgFar =>
      'Langt igjen, men det er verdt det!\nFortsett, du kommer fram til slutt!\nKenny står der oppe et sted og venter...\nPerfekt avstand for et eventyr!\nTa en kaffe, du har en del å gå.\nDen arktiske vinden roper navnet ditt!\nKenny: «Jeg kan vente. Jeg er laget av plast.»\nDu er på rett spor!\nBare noen bakker til... og fjell... og fjorder.\nDet er dette beina er til for!\nEn god tur har aldri skadet noen.\nKenny øver på posituren til du kommer.\nUtsikten blir verdt det!\nEventyrmodus: AKTIVERT';

  @override
  String get msgMediumFar =>
      'Nå begynner det å ligne noe!\nKenny begynner å bli spent!\nIkke verst! Stå på!\nDu kunne jogget dette på... en stund.\nFjellufta kommer nærmere!\nKenny: «Jeg tror jeg hører skritt!»\nDu gjør framskritt, sjef!\nStatuen venter på besøk!\nEn rask gåtur... på flere timer.\nKenny pusser hetta si for deg!\nDu er offisielt «i området»!\nLokal GPS: «Varmere!»\nKenny kan nesten lukte pågangsmotet ditt.\nNedtellingen har startet!';

  @override
  String get msgGettingCloser =>
      'Det blir varmere...\nKenny merker en forstyrrelse i Kraften!\nDu er i nabolaget!\nIkke langt igjen, fortsett!\nInnspurten nærmer seg!\nKenny: «Mmmph mmph!» (Det betyr at han er spent)\nDu kunne spurtet dette! Ikke gjør det, men du kunne.\nSnart på ropeavstand!\nFjellet er rett der!\nKenny tar en liten dans!\nDu kan nesten kjenne de 14 kiloene med ABS-plast!\nNå blir det alvor!\nLegenden venter!\nSluttboss-territorium!\nKenny blir nervøs av forventning!\nOppdraget ditt nærmer seg slutten!';

  @override
  String get msgPrettyClose =>
      'Så nærme! Kenny er like i nærheten!\nDere er praktisk talt naboer nå!\nBare en kort gåtur unna!\nKenny: «Jeg hører mobilen din!»\nDen oransje parkasen er nær...\nKanskje du ser et glimt av gull!\nSnart tid for selfie!\nKenny gjør klar sin beste positur!\nSteinringen venter!\nBare over den bakken... kanskje.\nArktisk trening på gang!\nKennys hjerte hadde banket hvis han hadde et!\nØyeblikket nærmer seg!\nSjekk batteriet på kameraet!\nDu er på oppløpssiden!';

  @override
  String get msgVeryClose =>
      'Se deg rundt, Kenny er nær!\nKenny ser deg sikkert allerede!\nPå tide å begynne å lete!\nDen oransje figuren venter!\nDu er så godt som framme!\nKenny: «Her borte!»\nSer du steinene?\nDen hellige grunnen er nær!\nFotomulighet i sikte!\nKenny vinker! (Egentlig ikke, han er av plast)\nHold utkikk etter oransje!\nMysteriet avslører seg!\nDu skriver historie!\nStatuen er innen rekkevidde!\nKenny gjør sin beste statue-imitasjon!\nNesten så du kan ta på ham!';

  @override
  String get msgAlmostThere =>
      'Du er SÅ NÆRME!\nKenny er rett der!\nBare noen få skritt til!\nSer du det oransje?!\nLEGENDEN ER NÆR!\nKenny: «MMMPH MMPH MMPH!»\nSeieren er like rundt hjørnet!\nOppdraget er nesten fullført!\n14 kilo med herlighet venter!\nSett steinringen?\nKenny tar en gledesdans!\nPrestasjon nesten låst opp!\nProfetien går i oppfyllelse!\nSiste innflyging!\nGjør deg klar for noe rått!';

  @override
  String get msgSoClose =>
      'RETT DER!\nKENNY ER BOKSTAVELIG TALT RETT DER!\nSNU DEG!\nDU KAN TA PÅ HAM!\nØYEBLIKKET ER KOMMET!\nKenny: *begeistrede plastlyder*\nMÅLET ER I SIKTE!\nTID FOR SEIERSDANS!\nLEGENDEN STÅR FORAN DEG!\n14 KILO REN KUNST!\nTA BILDET!\nNYT ÆREN!\nDU FANT HAM!\nOPPDRAGET ER FULLFØRT!\nKENNY GODKJENNER!';

  @override
  String get msgYouMadeIt =>
      'DU ER SÅ GODT SOM FRAMME!\nGI KENNY EN KLEM!\nPRESTASJON LÅST OPP: KENNY FUNNET!\nDU KLARTE DET! DU KLARTE DET FAKTISK!\nKenny: «Mmmph!» (Velkommen!)\nSteinringen ønsker deg velkommen!\n14 kilo ABS-plast i all sin prakt!\nDu fant den arktiske Kenny!\nDette er øyeblikket!\nDen mystiske statuen avslører seg!\nTa ALLE bildene!\nKenny setter pris på innsatsen din!\nArktisk legendestatus: OPPNÅDD!\nNå er du en del av historien!\nKenny har ventet på deg!\nTuren var verdt det!\nIkke glem å ta et bilde!\nKenny: *glade dempede lyder*\nDu fullførte pilegrimsferden!\nLEGENDARISK!';
}
