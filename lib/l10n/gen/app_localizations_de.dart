// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Wo ist Kenny?';

  @override
  String get navDistance => 'Entfernung';

  @override
  String get navSounds => 'Sounds';

  @override
  String get navModel => '3D-Modell';

  @override
  String get distanceTitle => 'Entfernung zu Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nWo ist Kenny?\nOh mein Gott, wo ist Kenny?!\nKenny? KENNY!\nSuche die goldene Statue...\nHorche nach gedämpften Lauten...';

  @override
  String get gpsAccuracyTitle => 'GPS-Genauigkeit';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Aktuelle Genauigkeit: $meters Meter';
  }

  @override
  String get accuracyExcellent => 'Sehr gut';

  @override
  String get accuracyGood => 'Gut';

  @override
  String get accuracyPoor => 'Schwach';

  @override
  String get gpsExcellentText =>
      'Dein GPS-Signal ist hervorragend! Die Entfernung ist sehr genau.';

  @override
  String get gpsGoodText =>
      'Das GPS-Signal ist gut. Die Entfernung kann um ein paar Meter abweichen.';

  @override
  String get gpsPoorText =>
      'Das GPS-Signal ist schwach. Geh am besten ins Freie, um die Genauigkeit zu verbessern.';

  @override
  String get compassTitle => 'Kompass';

  @override
  String compassAccuracy(String degrees) {
    return 'Kompassgenauigkeit: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Kompassgenauigkeit: unbekannt';

  @override
  String get compassGoodText =>
      'Gut: Der Pfeil um die Entfernung zeigt direkt zu Kenny.';

  @override
  String get compassCalibrateText =>
      'Gerade nicht genau. Bewege dein Handy ein paarmal in Form einer Acht, weg von Autos und Metall.';

  @override
  String get gotIt => 'Alles klar';

  @override
  String get errorGpsOffTitle => 'GPS ist aus';

  @override
  String get errorGpsOffText =>
      'Aktiviere die Standortbestimmung, um Kenny zu finden';

  @override
  String get errorPermissionTitle => 'Standortzugriff nötig';

  @override
  String get errorPermissionText =>
      'Wir brauchen Zugriff auf deinen Standort, um Kenny zu orten';

  @override
  String get errorBlockedTitle => 'Standort blockiert';

  @override
  String get errorBlockedText =>
      'Erlaube den Standortzugriff in den Einstellungen';

  @override
  String get errorReducedTitle => 'Genauer Standort nötig';

  @override
  String get errorReducedText =>
      'Aktiviere den genauen Standort für eine exakte Entfernung';

  @override
  String get actionEnableGps => 'GPS aktivieren';

  @override
  String get actionGrantPermission => 'Erlauben';

  @override
  String get actionOpenSettings => 'Einstellungen öffnen';

  @override
  String get actionCheckAgain => 'Erneut prüfen';

  @override
  String get unitMetric => 'Metrisch';

  @override
  String get unitImperial => 'Imperial';

  @override
  String get accuracyLabel => 'Genauigkeit (m)';

  @override
  String get soundOn => 'Ton AN';

  @override
  String get soundOff => 'Ton AUS';

  @override
  String get tooFarTitle => 'Du bist viel zu weit weg!';

  @override
  String get tooFarSubtitle => 'Komm Norwegen mal etwas näher';

  @override
  String get youFoundKenny => 'DU HAST KENNY GEFUNDEN!';

  @override
  String get cardinals => 'N,NO,O,SO,S,SW,W,NW';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny ist im $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Geradeaus · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return '$degrees° nach rechts · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return '$degrees° nach links · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Richtung zu Kenny: $caption';
  }

  @override
  String get warmer => 'Wärmer!';

  @override
  String get colder => 'Kälter…';

  @override
  String get cardTitle => 'ICH HABE KENNY GEFUNDEN!';

  @override
  String cardVisit(String date, int count) {
    return '$date · Besuch Nr. $count';
  }

  @override
  String get takeSelfie => 'Selfie machen';

  @override
  String get share => 'Teilen';

  @override
  String get close => 'Schließen';

  @override
  String get hashtagsHint =>
      'Beim Teilen werden die Hashtags kopiert: Füge sie in deinen Post ein';

  @override
  String shareError(String error) {
    return 'Teilen fehlgeschlagen: $error';
  }

  @override
  String get shareCaption =>
      'Ich habe Kenny auf dem Finnlandsfjellet in Tromsø gefunden! 🧡';

  @override
  String get modelParts => 'Teile';

  @override
  String get modelWireframe => 'Drahtgitter';

  @override
  String modelPrintedIn(String material) {
    return 'gedruckt aus $material';
  }

  @override
  String get aboutTitle => 'Über Kenny';

  @override
  String get revealTitle => 'Standort verraten?';

  @override
  String get revealBody =>
      'Willst du Kennys genauen Standort wirklich aufdecken?\n\nDer halbe Spaß ist, ihn selbst auf dem Finnlandsfjellet zu finden!';

  @override
  String get keepHidden => 'Geheim halten';

  @override
  String get reveal => 'Aufdecken';

  @override
  String get statueTitle => 'Die Kenny-Statue';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norwegen';

  @override
  String get mysteryTitle => 'Das Rätsel am Berg';

  @override
  String get mysteryBody =>
      'Im Juli 2025 entdeckten Wanderer auf dem Berg Finnlandsfjellet in Tromsø, Norwegen, etwas Ungewöhnliches: eine golden glänzende Bronzestatue inmitten eines sorgfältig gelegten Steinkreises.\n\nAina Wikestad Sundfær (52) war mit ihrem Hund unterwegs, als ihr in der offenen Landschaft etwas Glänzendes auffiel. Zuerst hielt sie es für einen Buddha oder eine religiöse Figur. Doch das verborgene Gesicht und die markante Kapuze verrieten die Wahrheit: Es war Kenny McCormick aus South Park!\n\nDas mysteriöse Auftauchen schaffte es in die landesweiten Nachrichten und wurde zur Sommersensation in Nordnorwegen.';

  @override
  String get artistTitle => 'Der Künstler hinter der Statue';

  @override
  String get artistBody =>
      'Das Rätsel löste sich, als sich der Künstler zu erkennen gab: Erwin Ried, ein chilenischer Softwareentwickler, der in Tromsø lebt, hatte die Statue geschaffen.\n\nKenny musste sich früher als geplant „outen“, als eine Lokalzeitung einen alten Reddit-Post über den Bau der Statue entdeckte. Der Post löste eine unerwartete kulturelle Debatte aus: Amerikaner kritisierten, dass eine Statue in unberührter Natur aufgestellt wurde, während Norweger sie begeistert feierten. Manche Norweger meinten sogar, Kenny „beriker naturen“ (bereichert die Natur) und verleihe der Berglandschaft Charakter.\n\nAuf die Frage, warum ausgerechnet Kenny, erklärte Erwin:\n„South Park ist meine Lieblingsserie! Ich finde, Kenny und Tromsø passen gut zusammen. Er wird den Schnee lieben, die Nordlichter (nordlys) und noch viel mehr.“\n\nZusammen mit seinem Freund Cristophe Dierick trug Erwin die 14 kg schwere Kenny-Skulptur auf den Finnlandsfjellet.';

  @override
  String get creationTitle => 'Die Entstehung';

  @override
  String get creationBody =>
      'Das ist nicht irgendeine Statue. Sie steckt voller Liebe und Ingenieurskunst:\n\n• 14 Kilogramm ABS-Kunststoff\n• Zwei Wochen lang 3D-gedruckt\n• In mehreren Teilen gedruckt\n• Unzählige Stunden Zusammenbauen und Kleben\n• Wetterfeste Konstruktion\n• Von zwei Personen auf den Berg getragen\n\nDie Statue wurde so konstruiert, dass sie dem rauen arktischen Klima standhält. Von eisigen Wintern bis zu Sommern mit Mitternachtssonne.\n\nDetails zum 3D-Modell und zum Druck findest du unten unter Credits.';

  @override
  String get locationTitle => 'Der Standort';

  @override
  String get revealLocation => 'Standort aufdecken';

  @override
  String get kennysLocation => 'Kennys Standort';

  @override
  String get latitude => 'Breitengrad';

  @override
  String get longitude => 'Längengrad';

  @override
  String get altitude => 'Höhe';

  @override
  String altitudeValue(String meters) {
    return '$meters Meter';
  }

  @override
  String get tapToOpenMaps => 'Tippen, um in Karten zu öffnen';

  @override
  String get officialTitle => 'Offizielle Stellungnahme';

  @override
  String get officialBody =>
      'Henrik Romsaas, Berater für Outdoor-Erholung der Gemeinde Tromsø, sagte der Zeitung Nordlys:\n\n„Kenny hat keine Erlaubnis, auf dem Finnlandsfjellet zu ‚wohnen‘. Aber solange von ihm keine Verschmutzung ausgeht, er niemanden gefährdet und den Weg nicht versperrt, kann er meiner Meinung nach einfach dort stehen bleiben, bis jemand etwas anderes entscheidet.“';

  @override
  String get whyTitle => 'Warum Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick ist bekannt für seine gedämpfte Sprache (dank seiner Kapuze), seine unglückliche Angewohnheit, in fast jeder Folge zu sterben, und den unsterblichen Spruch: \"Oh my God, they killed Kenny! You bastard!\"\n\nDie Wahl fiel auf Kenny, weil er für Humor, Durchhaltevermögen und die unerwartete Freude steht, an einem wunderschönen, abgelegenen Ort etwas völlig Absurdes zu entdecken.';

  @override
  String get newsTitle => 'In den Medien';

  @override
  String get tagTitle => 'Markiere Kenny online';

  @override
  String get hashtagsCopied => 'Hashtags kopiert!';

  @override
  String get tapToCopyHashtags => 'Tippen, um alle Hashtags zu kopieren';

  @override
  String get visitTitle => 'Besuche Kenny';

  @override
  String get visitBody =>
      'Kenny wartet auf dich! Ob South-Park-Fan, Wanderfreund oder Liebhaber kreativer Kunstinstallationen: Der Weg zu Kenny lohnt sich.\n\nVergiss nicht:\n• Ein Foto mit Kenny zu machen\n• Den Steinkreis zu respektieren\n• Keine Spuren zu hinterlassen (außer Fußabdrücken)\n• Deinen Besuch online zu teilen!';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditAppStatue => 'App & Statue';

  @override
  String get credit3dModel => '3D-Modell';

  @override
  String get creditPrintedOn => 'Gedruckt auf';

  @override
  String get creditSounds => 'Soundeffekte';

  @override
  String get disclaimerTitle => 'HAFTUNGSAUSSCHLUSS';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick sowie alle zugehörigen Figuren und Elemente sind Marken von Comedy Central / Paramount Global.\n\nDies ist ein inoffizielles Fanprojekt. Weder diese App noch ihr Ersteller stehen in Verbindung mit Comedy Central, Paramount, South Park Studios, Matt Stone oder Trey Parker, noch wurden sie von diesen autorisiert oder unterstützt.\n\nDieses Projekt wurde mit Liebe und Respekt für die Serie gemacht. Eine Urheberrechtsverletzung ist nicht beabsichtigt.';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get privacySettings => 'Datenschutzeinstellungen';

  @override
  String get msgTooFar =>
      'Kenny wartet in Tromsø, Norwegen, auf dich!\nZeit, einen Flug in die Arktis zu buchen!\nNorwegen ruft... gehst du ran?\nKenny kann dich von hier nicht mal sehen.\nDu bist so weit weg, Kenny hält dich schon für ein Gerücht.\nPlot-Twist: Du musst tatsächlich hinreisen.\nGPS sagt: „Ist das dein Ernst?“\nKenny: „Ich warte dann mal hier... für immer, schätze ich.“\nDu könntest laufen, aber ich rate davon ab.\nKenny friert schon beim Warten auf dich.';

  @override
  String get msgVeryFar =>
      'Immer noch ziemlich weit, aber immerhin versuchst du es!\nDu bist ungefähr in der Nähe von Norwegen, vielleicht?\nKenny spürt fast deine Anwesenheit... nicht wirklich.\nMarathonläufer wären jetzt schon platt.\nSchon mal über Teleportation nachgedacht?\nEine malerische Fahrt wartet auf dich!\nEs wird wärmer... na ja, geografisch eher kälter.\nKenny: „Kommt da jemand? Hallo?“\nAuch die längste Reise beginnt mit... noch vielen Kilometern.\nPack Proviant ein, das dauert noch.';

  @override
  String get msgFar =>
      'Noch ein weiter Weg, aber er lohnt sich!\nBleib dran, du kommst schon an!\nKenny ist irgendwo da oben und wartet...\nPerfekte Entfernung für ein Abenteuer!\nHol dir einen Kaffee, du hast noch Strecke vor dir.\nDer arktische Wind ruft deinen Namen!\nKenny: „Ich kann warten. Ich bin aus Plastik.“\nDu bist auf dem richtigen Weg!\nNur noch ein paar Hügel... und Berge... und Fjorde.\nDafür hat man schließlich Beine!\nEine Wanderung hat noch niemandem geschadet.\nKenny übt schon seine Posen für deine Ankunft.\nDie Aussicht wird es wert sein!\nAbenteuermodus: AKTIVIERT';

  @override
  String get msgMediumFar =>
      'Jetzt geht\'s voran!\nKenny wird langsam aufgeregt!\nNicht schlecht! Weiter so!\nJoggen ginge auch... dauert halt ein Weilchen.\nDie Bergluft kommt näher!\nKenny: „Ich glaube, ich höre Schritte!“\nDu machst Fortschritte, Champion!\nDie Statue erwartet Besuch!\nEin flotter Spaziergang... von ein paar Stunden.\nKenny poliert schon seine Kapuze für dich!\nDu bist offiziell „in der Gegend“!\nLokales GPS: „Wärmer!“\nKenny kann deine Entschlossenheit fast riechen.\nDer Countdown läuft!';

  @override
  String get msgGettingCloser =>
      'Es wird wärmer...\nKenny spürt eine Erschütterung der Macht!\nDu bist in der Nachbarschaft!\nNicht mehr weit, weiter so!\nDie Zielgerade naht!\nKenny: „Mmmph mmph!“ (Das ist Vorfreude)\nDu könntest sprinten! Lass es, aber du könntest.\nFast in Rufweite!\nDer Berg ist direkt vor dir!\nKenny macht ein kleines Tänzchen!\nDu kannst die 14 kg ABS-Kunststoff fast spüren!\nJetzt wird\'s ernst!\nDie Legende wartet!\nEndgegner-Gebiet!\nKenny ist ganz nervös vor Vorfreude!\nDeine Mission ist fast geschafft!';

  @override
  String get msgPrettyClose =>
      'So nah! Kenny ist ganz in der Nähe!\nIhr seid praktisch Nachbarn!\nNur noch ein kurzer Spaziergang!\nKenny: „Ich höre dein Handy!“\nDer orange Parka ist nah...\nVielleicht siehst du schon etwas Gold glänzen!\nGleich Zeit für ein Selfie!\nKenny bereitet seine beste Pose vor!\nDer Steinkreis wartet!\nNur noch über den Hügel... vielleicht.\nArktisches Workout inklusive!\nKennys Herz würde rasen, wenn er eins hätte!\nDer Moment rückt näher!\nCheck den Akku deiner Kamera!\nDu bist auf der Zielgeraden!';

  @override
  String get msgVeryClose =>
      'Schau dich um, Kenny ist nah!\nKenny kann dich wahrscheinlich schon sehen!\nZeit, die Augen offen zu halten!\nDie orange Figur wartet!\nDu bist praktisch da!\nKenny: „Hier drüben!“\nSiehst du die Steine?\nDer heilige Boden ist nah!\nFotomotiv in Sicht!\nKenny winkt! (Nicht wirklich, er ist aus Plastik)\nHalt Ausschau nach Orange!\nDas Rätsel lüftet sich!\nDu schreibst Geschichte!\nDie Statue ist in Reichweite!\nKenny gibt seine beste Statuen-Imitation!\nFast zum Anfassen nah!';

  @override
  String get msgAlmostThere =>
      'Du bist SO NAH!\nKenny ist genau da!\nNur noch ein paar Schritte!\nSiehst du das Orange?!\nDIE LEGENDE IST NAH!\nKenny: „MMMPH MMPH MMPH!“\nDer Sieg ist zum Greifen nah!\nDeine Mission ist fast erfüllt!\n14 kg Herrlichkeit warten!\nSteinkreis entdeckt?\nKenny macht einen Freudentanz!\nErfolg fast freigeschaltet!\nDie Prophezeiung erfüllt sich!\nLandeanflug!\nMach dich bereit für was Großes!';

  @override
  String get msgSoClose =>
      'GENAU DA!\nKENNY IST BUCHSTÄBLICH GENAU DA!\nDREH DICH UM!\nDU KANNST IHN ANFASSEN!\nDER MOMENT IST GEKOMMEN!\nKenny: *aufgeregte Plastikgeräusche*\nZIEL IN SICHT!\nZEIT FÜR DEN SIEGESTANZ!\nDIE LEGENDE STEHT VOR DIR!\n14 KG PURE KUNST!\nMACH DAS FOTO!\nSONN DICH IM RUHM!\nDU HAST IHN GEFUNDEN!\nMISSION ERFÜLLT!\nKENNY IST BEGEISTERT!';

  @override
  String get msgYouMadeIt =>
      'DU BIST PRAKTISCH DA!\nUMARME KENNY!\nERFOLG FREIGESCHALTET: KENNY GEFUNDEN!\nDU HAST ES GESCHAFFT! WIRKLICH GESCHAFFT!\nKenny: „Mmmph!“ (Willkommen!)\nDer Steinkreis heißt dich willkommen!\n14 kg ABS-Kunststoff in voller Pracht!\nDu hast den arktischen Kenny gefunden!\nDas ist der Moment!\nDie mysteriöse Statue zeigt sich!\nMach ALLE Fotos!\nKenny weiß deinen Einsatz zu schätzen!\nStatus arktische Legende: ERREICHT!\nDu bist jetzt Teil der Geschichte!\nKenny hat auf dich gewartet!\nDie Reise hat sich gelohnt!\nVergiss das Foto nicht!\nKenny: *fröhliche gedämpfte Laute*\nDu hast die Pilgerreise geschafft!\nLEGENDÄR!';
}
