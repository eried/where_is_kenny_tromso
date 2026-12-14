// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Dov\'è Kenny?';

  @override
  String get navDistance => 'Distanza';

  @override
  String get navSounds => 'Suoni';

  @override
  String get navModel => 'Modello 3D';

  @override
  String get distanceTitle => 'Distanza da Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nDov\'è Kenny?\nOh mio Dio, dov\'è Kenny?!\nKenny? KENNY!\nCerco la statua dorata...\nAscolto suoni soffocati...';

  @override
  String get gpsAccuracyTitle => 'Precisione GPS';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Precisione attuale: $meters metri';
  }

  @override
  String get accuracyExcellent => 'Ottima';

  @override
  String get accuracyGood => 'Buona';

  @override
  String get accuracyPoor => 'Scarsa';

  @override
  String get gpsExcellentText =>
      'Il segnale GPS è ottimo! Le distanze sono molto precise.';

  @override
  String get gpsGoodText =>
      'Il segnale GPS è buono. La distanza può variare di qualche metro.';

  @override
  String get gpsPoorText =>
      'Il segnale GPS è debole. Spostati in un\'area aperta per una maggiore precisione.';

  @override
  String get compassTitle => 'Bussola';

  @override
  String compassAccuracy(String degrees) {
    return 'Precisione della bussola: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Precisione della bussola: sconosciuta';

  @override
  String get compassGoodText =>
      'Bene: la freccia intorno alla distanza punta dritta a Kenny.';

  @override
  String get compassCalibrateText =>
      'Ora non è precisa. Muovi il telefono disegnando un otto qualche volta, lontano da auto e metallo.';

  @override
  String get gotIt => 'Ok, capito';

  @override
  String get errorGpsOffTitle => 'GPS disattivato';

  @override
  String get errorGpsOffText => 'Attiva la posizione per trovare Kenny';

  @override
  String get errorPermissionTitle => 'Serve la posizione';

  @override
  String get errorPermissionText =>
      'Ci serve l\'accesso alla posizione per trovare Kenny';

  @override
  String get errorBlockedTitle => 'Posizione bloccata';

  @override
  String get errorBlockedText =>
      'Concedi il permesso di posizione nelle impostazioni';

  @override
  String get errorReducedTitle => 'Serve la posizione precisa';

  @override
  String get errorReducedText =>
      'Attiva la posizione precisa per una distanza accurata';

  @override
  String get actionEnableGps => 'Attiva GPS';

  @override
  String get actionGrantPermission => 'Concedi permesso';

  @override
  String get actionOpenSettings => 'Apri impostazioni';

  @override
  String get actionCheckAgain => 'Riprova';

  @override
  String get unitMetric => 'Metrico';

  @override
  String get unitImperial => 'Imperiale';

  @override
  String get accuracyLabel => 'Precisione (m)';

  @override
  String get soundOn => 'Audio ON';

  @override
  String get soundOff => 'Audio OFF';

  @override
  String get tooFarTitle => 'Sei troppo lontano!';

  @override
  String get tooFarSubtitle => 'Avvicinati alla Norvegia';

  @override
  String get youFoundKenny => 'HAI TROVATO KENNY!';

  @override
  String get cardinals => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny è a $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Sempre dritto · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Gira a destra di $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Gira a sinistra di $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Direzione verso Kenny: $caption';
  }

  @override
  String get warmer => 'Fuocherello!';

  @override
  String get colder => 'Acqua…';

  @override
  String get cardTitle => 'HO TROVATO KENNY!';

  @override
  String cardVisit(String date, int count) {
    return '$date · visita n. $count';
  }

  @override
  String get takeSelfie => 'Fai un selfie';

  @override
  String get share => 'Condividi';

  @override
  String get close => 'Chiudi';

  @override
  String get hashtagsHint =>
      'Gli hashtag vengono copiati quando condividi: incollali nel post';

  @override
  String shareError(String error) {
    return 'Impossibile condividere: $error';
  }

  @override
  String get shareCaption =>
      'Ho trovato Kenny sul Finnlandsfjellet, a Tromsø! 🧡';

  @override
  String get modelParts => 'Parti';

  @override
  String get modelWireframe => 'Wireframe';

  @override
  String modelPrintedIn(String material) {
    return 'stampato in $material';
  }

  @override
  String get aboutTitle => 'Info su Kenny';

  @override
  String get revealTitle => 'Rivelare la posizione?';

  @override
  String get revealBody =>
      'Sei sicuro di voler rivelare la posizione esatta di Kenny?\n\nMetà del divertimento è trovarlo da solo sul Finnlandsfjellet!';

  @override
  String get keepHidden => 'Tienila segreta';

  @override
  String get reveal => 'Rivela';

  @override
  String get statueTitle => 'La statua di Kenny';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norvegia';

  @override
  String get mysteryTitle => 'Il mistero sulla montagna';

  @override
  String get mysteryBody =>
      'Nel luglio 2025, alcuni escursionisti sul monte Finnlandsfjellet a Tromsø, in Norvegia, hanno scoperto qualcosa di insolito: una statua color bronzo dorato, al centro di un cerchio di pietre disposte con cura.\n\nAina Wikestad Sundfær (52 anni) stava camminando con il suo cane quando ha notato qualcosa di luccicante nel paesaggio aperto. All\'inizio ha pensato che fosse un Buddha o una figura religiosa. Ma il volto nascosto e l\'inconfondibile cappuccio hanno rivelato la verità: era Kenny McCormick di South Park!\n\nLa misteriosa apparizione è finita sui notiziari nazionali ed è diventata il caso dell\'estate nel nord della Norvegia.';

  @override
  String get artistTitle => 'L\'artista dietro la statua';

  @override
  String get artistBody =>
      'Il mistero è stato risolto quando l\'artista si è fatto avanti: a creare la statua era stato Erwin Ried, un ingegnere informatico cileno che vive a Tromsø.\n\nKenny è dovuto \"uscire allo scoperto\" prima del previsto, quando un giornale locale ha scovato un vecchio post su Reddit sulla costruzione della statua. Il post ha scatenato un inaspettato scontro culturale: gli americani hanno criticato l\'idea di mettere una statua nella natura incontaminata, mentre i norvegesi l\'hanno accolta con entusiasmo. Alcuni norvegesi hanno perfino sostenuto che Kenny \"beriker naturen\" (arricchisce la natura), dando carattere al paesaggio di montagna.\n\nAlla domanda \"perché proprio Kenny?\", Erwin ha spiegato:\n\"South Park è la mia serie preferita! Secondo me Kenny e Tromsø sono fatti l\'uno per l\'altra. Adorerà la neve, l\'aurora boreale (nordlys) e molto altro.\"\n\nInsieme al suo amico Cristophe Dierick, Erwin ha portato la scultura di Kenny da 14 kg fin sul Finnlandsfjellet.';

  @override
  String get creationTitle => 'La creazione';

  @override
  String get creationBody =>
      'Non è una statua qualunque. È frutto di passione e ingegneria:\n\n• 14 chilogrammi di plastica ABS\n• Stampata in 3D in due settimane\n• Stampata in più parti\n• Innumerevoli ore di montaggio e incollaggio\n• Costruzione resistente alle intemperie\n• Portata sulla montagna da due persone\n\nLa statua è stata progettata per resistere al duro clima artico. Dagli inverni gelidi alle estati del sole di mezzanotte.\n\nVedi la sezione Crediti qui sotto per i dettagli sul modello 3D e sulla stampa.';

  @override
  String get locationTitle => 'Il luogo';

  @override
  String get revealLocation => 'Rivela posizione';

  @override
  String get kennysLocation => 'Posizione di Kenny';

  @override
  String get latitude => 'Latitudine';

  @override
  String get longitude => 'Longitudine';

  @override
  String get altitude => 'Altitudine';

  @override
  String altitudeValue(String meters) {
    return '$meters metri';
  }

  @override
  String get tapToOpenMaps => 'Tocca per aprire in Mappe';

  @override
  String get officialTitle => 'Risposta ufficiale';

  @override
  String get officialBody =>
      'Henrik Romsaas, consulente per le attività all\'aperto del comune di Tromsø, ha dichiarato al quotidiano Nordlys:\n\n\"Kenny non ha il permesso di \'abitare\' sul Finnlandsfjellet. Tuttavia, finché non inquina, non rappresenta un pericolo per gli altri e non ostruisce il passaggio, penso che possa restare lì finché qualcuno non deciderà diversamente.\"';

  @override
  String get whyTitle => 'Perché Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick è famoso per il suo parlare soffocato (colpa del cappuccio), per la sfortunata abitudine di morire in quasi ogni episodio e per l\'immortale tormentone: \"Oh my God, they killed Kenny! You bastard!\"\n\nLa scelta di Kenny rappresenta l\'umorismo, la resilienza e la gioia inaspettata di trovare qualcosa di assurdo in un luogo bellissimo e remoto.';

  @override
  String get newsTitle => 'Sui media';

  @override
  String get tagTitle => 'Tagga Kenny online';

  @override
  String get hashtagsCopied => 'Hashtag copiati negli appunti!';

  @override
  String get tapToCopyHashtags => 'Tocca per copiare tutti gli hashtag';

  @override
  String get visitTitle => 'Visita Kenny';

  @override
  String get visitBody =>
      'Kenny ti aspetta! Che tu sia fan di South Park, appassionato di escursioni o semplicemente ami le installazioni artistiche creative, la camminata per incontrare Kenny ne vale la pena.\n\nNon dimenticare di:\n• Fare una foto con Kenny\n• Rispettare il cerchio di pietre\n• Non lasciare tracce (a parte le impronte)\n• Condividere la tua visita online!';

  @override
  String get creditsTitle => 'Crediti';

  @override
  String get creditAppStatue => 'App e statua';

  @override
  String get credit3dModel => 'Modello 3D';

  @override
  String get creditPrintedOn => 'Stampato con';

  @override
  String get creditSounds => 'Effetti sonori';

  @override
  String get disclaimerTitle => 'AVVERTENZA';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick e tutti i personaggi ed elementi correlati sono marchi di Comedy Central / Paramount Global.\n\nQuesto è un progetto non ufficiale creato da fan. Né questa app né il suo creatore sono affiliati a Comedy Central, Paramount, South Park Studios, Matt Stone o Trey Parker, né sono stati da loro autorizzati o approvati.\n\nQuesto progetto è stato realizzato con amore e rispetto per la serie. Non si intende violare alcun diritto d\'autore.';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get privacySettings => 'Impostazioni privacy';

  @override
  String get msgTooFar =>
      'Kenny ti aspetta a Tromsø, in Norvegia!\nÈ ora di prenotare un volo per l\'Artico!\nLa Norvegia chiama... rispondi?\nKenny da qui non ti vede nemmeno.\nSei così lontano che Kenny pensa tu sia una leggenda.\nColpo di scena: devi proprio viaggiare fin lì.\nIl GPS dice: \'Dici sul serio?\'\nKenny: \'Aspetterò qui... per sempre, credo.\'\nPotresti andarci a piedi, ma non te lo consiglio.\nKenny sta prendendo freddo ad aspettarti.';

  @override
  String get msgVeryFar =>
      'Ancora parecchio lontano, ma almeno ci provi!\nSei più o meno dalle parti della Norvegia, forse?\nKenny quasi percepisce la tua presenza... anzi no.\nUn maratoneta a quest\'ora sarebbe già stanco.\nHai mai pensato al teletrasporto?\nTi aspetta un viaggio panoramico!\nFuocherello... anzi, geograficamente sempre più freddo.\nKenny: \'Sta arrivando qualcuno? C\'è nessuno?\'\nUn viaggio di mille chilometri inizia con... tanti altri chilometri.\nPorta qualche snack, ci vorrà un po\'.';

  @override
  String get msgFar =>
      'C\'è ancora strada, ma ne vale la pena!\nContinua così, prima o poi arrivi!\nKenny è lassù da qualche parte, che aspetta...\nLa distanza perfetta per un\'avventura!\nPrenditi un caffè, hai un bel po\' di strada da fare.\nIl vento artico chiama il tuo nome!\nKenny: \'Posso aspettare. Sono di plastica.\'\nSei sulla strada giusta!\nSolo qualche collina... e montagna... e fiordo.\nLe gambe servono a questo!\nUna bella camminata non ha mai fatto male a nessuno.\nKenny sta provando le pose per il tuo arrivo.\nIl panorama ne varrà la pena!\nModalità avventura: ATTIVATA';

  @override
  String get msgMediumFar =>
      'Adesso sì che si ragiona!\nKenny comincia a emozionarsi!\nNiente male! Continua così!\nPotresti arrivarci di corsa in... un bel po\'.\nL\'aria di montagna si avvicina!\nKenny: \'Mi sembra di sentire dei passi!\'\nStai facendo progressi, campione!\nLa statua attende il suo visitatore!\nUna passeggiata veloce... di qualche ora.\nKenny si sta lucidando il cappuccio per te!\nSei ufficialmente \'in zona\'!\nGPS locale: \'Fuocherello!\'\nKenny quasi sente l\'odore della tua determinazione.\nIl conto alla rovescia è iniziato!';

  @override
  String get msgGettingCloser =>
      'Fuoco, fuocherello...\nKenny avverte un disturbo nella Forza!\nSei nei paraggi!\nManca poco, continua!\nL\'ultimo tratto si avvicina!\nKenny: \'Mmmph mmph!\' (È emozionato)\nPotresti fare uno sprint! Non farlo, ma potresti.\nQuasi a portata di voce!\nLa montagna è proprio lì!\nKenny sta facendo un balletto!\nSenti già i 14 kg di plastica ABS!\nSi fa sul serio!\nLa leggenda ti aspetta!\nZona boss finale!\nKenny è nervoso per l\'attesa!\nLa tua missione sta per compiersi!';

  @override
  String get msgPrettyClose =>
      'Ci sei quasi! Kenny è qui vicino!\nOrmai siete praticamente vicini di casa!\nSolo una breve camminata!\nKenny: \'Sento il tuo telefono!\'\nIl parka arancione è vicino...\nPotresti vedere un luccichio dorato!\nQuasi ora del selfie!\nKenny sta preparando la sua posa migliore!\nIl cerchio di pietre ti aspetta!\nAppena dietro quella collina... forse.\nChe allenamento artico!\nA Kenny batterebbe forte il cuore, se ne avesse uno!\nIl momento si avvicina!\nControlla la batteria della fotocamera!\nSei nell\'ultimo tratto!';

  @override
  String get msgVeryClose =>
      'Guardati intorno, Kenny è vicino!\nKenny probabilmente ti vede già!\nÈ ora di cercare!\nLa figura arancione ti aspetta!\nCi sei praticamente!\nKenny: \'Sono qui!\'\nVedi le pietre?\nIl luogo sacro è vicino!\nOccasione fotografica in arrivo!\nKenny ti saluta! (Non proprio, è di plastica)\nOcchi aperti, cerca l\'arancione!\nIl mistero si svela!\nStai facendo la storia!\nLa statua è a portata di mano!\nKenny fa la sua migliore imitazione di una statua!\nQuasi lo tocchi!';

  @override
  String get msgAlmostThere =>
      'Sei VICINISSIMO!\nKenny è proprio lì!\nAncora qualche passo!\nVedi l\'arancione?!\nLA LEGGENDA È VICINA!\nKenny: \'MMMPH MMPH MMPH!\'\nLa vittoria è imminente!\nLa tua missione è quasi compiuta!\n14 kg di gloria ti aspettano!\nCerchio di pietre avvistato?\nKenny fa la danza della gioia!\nObiettivo quasi sbloccato!\nLa profezia si avvera!\nAvvicinamento finale!\nPreparati a qualcosa di epico!';

  @override
  String get msgSoClose =>
      'È LÌ!\nKENNY È LETTERALMENTE LÌ!\nGIRATI!\nPUOI TOCCARLO!\nÈ ARRIVATO IL MOMENTO!\nKenny: *versi di plastica entusiasta*\nOBIETTIVO IN VISTA!\nÈ L\'ORA DEL BALLETTO DELLA VITTORIA!\nLA LEGGENDA È DAVANTI A TE!\n14 KG DI PURA ARTE!\nSCATTA LA FOTO!\nGODITI LA GLORIA!\nL\'HAI TROVATO!\nMISSIONE COMPIUTA!\nKENNY APPROVA!';

  @override
  String get msgYouMadeIt =>
      'CI SEI PRATICAMENTE!\nDAI UN ABBRACCIO A KENNY!\nOBIETTIVO SBLOCCATO: KENNY TROVATO!\nCE L\'HAI FATTA! CE L\'HAI DAVVERO FATTA!\nKenny: \'Mmmph!\' (Benvenuto!)\nIl cerchio di pietre ti dà il benvenuto!\n14 kg di gloriosa plastica ABS!\nHai trovato il Kenny artico!\nÈ questo il momento!\nLa statua misteriosa si rivela!\nFai TUTTE le foto!\nKenny apprezza la tua dedizione!\nStatus di leggenda artica: RAGGIUNTO!\nOra fai parte della storia!\nKenny ti stava aspettando!\nIl viaggio ne è valso la pena!\nNon dimenticare di fare una foto!\nKenny: *felici suoni soffocati*\nHai completato il pellegrinaggio!\nLEGGENDARIO!';
}
