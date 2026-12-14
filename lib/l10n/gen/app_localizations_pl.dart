// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Gdzie jest Kenny?';

  @override
  String get navDistance => 'Odległość';

  @override
  String get navSounds => 'Dźwięki';

  @override
  String get navModel => 'Model 3D';

  @override
  String get distanceTitle => 'Odległość do Kenny\'ego';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nGdzie jest Kenny?\nO mój Boże, gdzie jest Kenny?!\nKenny? KENNY!\nSzukam złotego posągu...\nNasłuchuję stłumionych dźwięków...';

  @override
  String get gpsAccuracyTitle => 'Dokładność GPS';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Obecna dokładność: $meters m';
  }

  @override
  String get accuracyExcellent => 'Doskonała';

  @override
  String get accuracyGood => 'Dobra';

  @override
  String get accuracyPoor => 'Słaba';

  @override
  String get gpsExcellentText =>
      'Sygnał GPS jest doskonały! Pomiary odległości są bardzo dokładne.';

  @override
  String get gpsGoodText =>
      'Sygnał GPS jest dobry. Odległość może się różnić o kilka metrów.';

  @override
  String get gpsPoorText =>
      'Sygnał GPS jest słaby. Przejdź na otwarty teren, aby poprawić dokładność.';

  @override
  String get compassTitle => 'Kompas';

  @override
  String compassAccuracy(String degrees) {
    return 'Dokładność kompasu: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Dokładność kompasu: nieznana';

  @override
  String get compassGoodText =>
      'Dobrze: strzałka wokół odległości wskazuje prosto na Kenny\'ego.';

  @override
  String get compassCalibrateText =>
      'Teraz niedokładny. Porusz telefonem kilka razy po ósemce, z dala od samochodów i metalu.';

  @override
  String get gotIt => 'Jasne';

  @override
  String get errorGpsOffTitle => 'GPS jest wyłączony';

  @override
  String get errorGpsOffText => 'Włącz lokalizację, aby znaleźć Kenny\'ego';

  @override
  String get errorPermissionTitle => 'Potrzebny dostęp do lokalizacji';

  @override
  String get errorPermissionText =>
      'Potrzebujemy dostępu do lokalizacji, aby namierzyć Kenny\'ego';

  @override
  String get errorBlockedTitle => 'Lokalizacja zablokowana';

  @override
  String get errorBlockedText =>
      'Zezwól na dostęp do lokalizacji w ustawieniach';

  @override
  String get errorReducedTitle => 'Potrzebna dokładna lokalizacja';

  @override
  String get errorReducedText =>
      'Włącz dokładną lokalizację, aby odległość była precyzyjna';

  @override
  String get actionEnableGps => 'Włącz GPS';

  @override
  String get actionGrantPermission => 'Zezwól';

  @override
  String get actionOpenSettings => 'Otwórz ustawienia';

  @override
  String get actionCheckAgain => 'Sprawdź ponownie';

  @override
  String get unitMetric => 'Metryczne';

  @override
  String get unitImperial => 'Imperialne';

  @override
  String get accuracyLabel => 'Dokładność (m)';

  @override
  String get soundOn => 'Dźwięk WŁ.';

  @override
  String get soundOff => 'Dźwięk WYŁ.';

  @override
  String get tooFarTitle => 'Jesteś za daleko!';

  @override
  String get tooFarSubtitle => 'Podejdź bliżej Norwegii';

  @override
  String get youFoundKenny => 'KENNY ZNALEZIONY!';

  @override
  String get cardinals => 'N,NE,E,SE,S,SW,W,NW';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny jest w kierunku: $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Prosto przed tobą · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Skręć w prawo o $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Skręć w lewo o $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Kierunek do Kenny\'ego: $caption';
  }

  @override
  String get warmer => 'Cieplej!';

  @override
  String get colder => 'Zimniej…';

  @override
  String get cardTitle => 'KENNY ZNALEZIONY!';

  @override
  String cardVisit(String date, int count) {
    return '$date · wizyta nr $count';
  }

  @override
  String get takeSelfie => 'Zrób selfie';

  @override
  String get share => 'Udostępnij';

  @override
  String get close => 'Zamknij';

  @override
  String get hashtagsHint =>
      'Hashtagi kopiują się przy udostępnianiu: wklej je w swoim poście';

  @override
  String shareError(String error) {
    return 'Nie udało się udostępnić: $error';
  }

  @override
  String get shareCaption =>
      'Kenny znaleziony na Finnlandsfjellet w Tromsø! 🧡';

  @override
  String get modelParts => 'Części';

  @override
  String get modelWireframe => 'Siatka';

  @override
  String modelPrintedIn(String material) {
    return 'wydruk: $material';
  }

  @override
  String get aboutTitle => 'O Kennym';

  @override
  String get revealTitle => 'Pokazać lokalizację?';

  @override
  String get revealBody =>
      'Na pewno chcesz zobaczyć dokładną lokalizację Kenny\'ego?\n\nPołowa zabawy to samodzielne odnalezienie go na Finnlandsfjellet!';

  @override
  String get keepHidden => 'Zachowaj w tajemnicy';

  @override
  String get reveal => 'Pokaż';

  @override
  String get statueTitle => 'Posąg Kenny\'ego';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norwegia';

  @override
  String get mysteryTitle => 'Tajemnica na górze';

  @override
  String get mysteryBody =>
      'W lipcu 2025 roku turyści na górze Finnlandsfjellet w Tromsø w Norwegii odkryli coś niezwykłego: posąg w kolorze złotego brązu, stojący w kręgu starannie ułożonych kamieni.\n\nAina Wikestad Sundfær (52 l.) wędrowała z psem, gdy dostrzegła coś błyszczącego w otwartym krajobrazie. Początkowo myślała, że to Budda albo jakaś postać religijna. Jednak zasłonięta twarz i charakterystyczny kaptur zdradziły prawdę. To był Kenny McCormick z South Park!\n\nTajemnicze znalezisko trafiło do ogólnokrajowych wiadomości i stało się letnią sensacją w północnej Norwegii.';

  @override
  String get artistTitle => 'Artysta stojący za posągiem';

  @override
  String get artistBody =>
      'Zagadka się wyjaśniła, gdy artysta się ujawnił. Posąg stworzył Erwin Ried, chilijski inżynier oprogramowania mieszkający w Tromsø.\n\nKenny musiał „wyjść z ukrycia” wcześniej, niż planowano, gdy lokalna gazeta odkryła stary post na Reddicie o budowie posągu. Post wywołał nieoczekiwany podział kulturowy. Amerykanie krytykowali stawianie posągu w dziewiczej przyrodzie, a Norwegowie przyjęli go z entuzjazmem. Niektórzy Norwegowie twierdzili nawet, że Kenny „beriker naturen” (wzbogaca przyrodę), dodając charakteru górskiemu krajobrazowi.\n\nZapytany, dlaczego akurat Kenny, Erwin wyjaśnił:\n„South Park to mój ulubiony serial! Czuję, że Kenny i Tromsø do siebie pasują. Pokocha śnieg, zorzę polarną (nordlys) i nie tylko.”\n\nRazem z przyjacielem, Cristophe\'em Dierickiem, Erwin wniósł ważącą 14 kg rzeźbę Kenny\'ego na Finnlandsfjellet.';

  @override
  String get creationTitle => 'Jak powstał Kenny';

  @override
  String get creationBody =>
      'To nie jest zwykły posąg. To owoc pasji i inżynierii:\n\n• 14 kilogramów plastiku ABS\n• Drukowany w 3D przez dwa tygodnie\n• Wydrukowany w wielu częściach\n• Niezliczone godziny składania i klejenia\n• Konstrukcja odporna na warunki pogodowe\n• Wniesiony na górę przez dwie osoby\n\nPosąg zaprojektowano tak, by wytrzymał surowe arktyczne warunki: od mroźnych zim po lata, gdy słońce w ogóle nie zachodzi.\n\nSzczegóły modelu 3D i druku znajdziesz poniżej, w sekcji Twórcy.';

  @override
  String get locationTitle => 'Lokalizacja';

  @override
  String get revealLocation => 'Pokaż lokalizację';

  @override
  String get kennysLocation => 'Lokalizacja Kenny\'ego';

  @override
  String get latitude => 'Szerokość';

  @override
  String get longitude => 'Długość';

  @override
  String get altitude => 'Wysokość';

  @override
  String altitudeValue(String meters) {
    return '$meters m n.p.m.';
  }

  @override
  String get tapToOpenMaps => 'Dotknij, aby otworzyć w Mapach';

  @override
  String get officialTitle => 'Oficjalna odpowiedź';

  @override
  String get officialBody =>
      'Henrik Romsaas, doradca ds. rekreacji na świeżym powietrzu w gminie Tromsø, powiedział gazecie Nordlys:\n\n„Kenny nie ma pozwolenia, by »mieszkać« na Finnlandsfjellet. Jednak dopóki nie zanieczyszcza środowiska, nie stanowi zagrożenia dla innych i nie blokuje przejścia, myślę, że może tam po prostu zostać, dopóki ktoś nie zdecyduje inaczej.”';

  @override
  String get whyTitle => 'Dlaczego Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick słynie z niewyraźnej mowy (przez kaptur), pechowej skłonności do umierania niemal w każdym odcinku i nieśmiertelnego powiedzonka: \"Oh my God, they killed Kenny! You bastard!\"\n\nWybór Kenny\'ego to symbol humoru, wytrwałości i nieoczekiwanej radości z odnalezienia czegoś absurdalnego w pięknym, odludnym miejscu.';

  @override
  String get newsTitle => 'W mediach';

  @override
  String get tagTitle => 'Oznacz Kenny\'ego w sieci';

  @override
  String get hashtagsCopied => 'Hashtagi skopiowane do schowka!';

  @override
  String get tapToCopyHashtags => 'Dotknij, aby skopiować wszystkie hashtagi';

  @override
  String get visitTitle => 'Odwiedź Kenny\'ego';

  @override
  String get visitBody =>
      'Kenny na ciebie czeka! Niezależnie od tego, czy jesteś fanem South Park, miłośnikiem wędrówek, czy po prostu lubisz kreatywne instalacje artystyczne, wyprawa do Kenny\'ego jest tego warta.\n\nNie zapomnij:\n• Zrobić sobie zdjęcia z Kennym\n• Uszanować ułożenie kamiennego kręgu\n• Nie zostawiać śladów (poza odciskami butów)\n• Pochwalić się wizytą w sieci!';

  @override
  String get creditsTitle => 'Twórcy';

  @override
  String get creditAppStatue => 'Aplikacja i posąg';

  @override
  String get credit3dModel => 'Model 3D';

  @override
  String get creditPrintedOn => 'Wydrukowano na';

  @override
  String get creditSounds => 'Efekty dźwiękowe';

  @override
  String get disclaimerTitle => 'ZASTRZEŻENIE';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick oraz wszystkie powiązane postacie i elementy są znakami towarowymi Comedy Central / Paramount Global.\n\nTo nieoficjalny projekt fanowski. Ani ta aplikacja, ani jej twórca nie są w żaden sposób powiązani z Comedy Central, Paramount, South Park Studios, Mattem Stone\'em ani Treyem Parkerem, nie mają też ich autoryzacji ani poparcia.\n\nProjekt powstał z miłości i szacunku do serialu. Nie ma w nim zamiaru naruszania praw autorskich.';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get privacySettings => 'Ustawienia prywatności';

  @override
  String get msgTooFar =>
      'Kenny czeka na ciebie w Tromsø w Norwegii!\nCzas zarezerwować lot do Arktyki!\nNorwegia dzwoni... odbierzesz?\nKenny nawet cię stąd nie widzi.\nJesteś tak daleko, że Kenny myśli, że jesteś mitem.\nZwrot akcji: naprawdę trzeba tam pojechać.\nGPS pyta: \'Serio?\'\nKenny: \'To ja tu poczekam... chyba na zawsze.\'\nMożna dojść pieszo, ale nie polecam.\nKenny już marznie, czekając na ciebie.';

  @override
  String get msgVeryFar =>
      'Wciąż daleko, ale przynajmniej próbujesz!\nJesteś gdzieś w okolicach Norwegii... może?\nKenny prawie wyczuwa twoją obecność... no, nie do końca.\nMaratończycy byliby już zmęczeni.\nA może teleportacja?\nCzeka cię malownicza trasa!\nRobi się cieplej... choć geograficznie raczej zimniej.\nKenny: \'Ktoś idzie? Halo?\'\nPodróż tysiąca kilometrów zaczyna się od... kolejnych kilometrów.\nSpakuj przekąski, to trochę potrwa.';

  @override
  String get msgFar =>
      'Długa droga, ale warto!\nIdź dalej, w końcu dotrzesz!\nKenny jest gdzieś tam w górze i czeka...\nIdealny dystans na przygodę!\nWeź kawę, sporo przed tobą.\nArktyczny wiatr woła twoje imię!\nKenny: \'Mogę poczekać. Jestem z plastiku.\'\nJesteś na dobrej drodze!\nJeszcze tylko parę wzgórz... i gór... i fiordów.\nOd tego są nogi!\nPorządna wędrówka jeszcze nikomu nie zaszkodziła.\nKenny ćwiczy pozy na twój przyjazd.\nWidok będzie tego wart!\nTryb przygody: WŁĄCZONY';

  @override
  String get msgMediumFar =>
      'No, coś się dzieje!\nKenny zaczyna się ekscytować!\nNieźle! Tak trzymaj!\nDałoby się to przebiec... w parę godzin.\nGórskie powietrze coraz bliżej!\nKenny: \'Chyba słyszę kroki!\'\nRobisz postępy, mistrzu!\nPosąg czeka na gościa!\nŻwawy spacerek... na kilka godzin.\nKenny poleruje dla ciebie kaptur!\nJesteś oficjalnie „w okolicy”!\nLokalny GPS: \'Cieplej!\'\nKenny prawie czuje twoją determinację.\nOdliczanie się zaczęło!';

  @override
  String get msgGettingCloser =>
      'Cieplej...\nKenny wyczuwa zakłócenie Mocy!\nJesteś już w sąsiedztwie!\nNiedaleko, idź dalej!\nZbliża się ostatnia prosta!\nKenny: \'Mmmph mmph!\' (To z ekscytacji)\nDałoby się to przebiec sprintem! Nie rób tego, ale dałoby się.\nJuż prawie na odległość krzyku!\nGóra jest tuż-tuż!\nKenny odstawia mały taniec!\nPrawie czuć te 14 kg plastiku ABS!\nRobi się poważnie!\nLegenda czeka!\nTeren ostatniego bossa!\nKenny aż się denerwuje z niecierpliwości!\nTwoja misja dobiega końca!';

  @override
  String get msgPrettyClose =>
      'Tak blisko! Kenny jest niedaleko!\nJesteście praktycznie sąsiadami!\nJuż tylko krótki spacer!\nKenny: \'Słyszę twój telefon!\'\nPomarańczowa kurtka jest blisko...\nMoże dostrzeżesz złoty błysk!\nZaraz czas na selfie!\nKenny przygotowuje najlepszą pozę!\nKamienny krąg czeka!\nTuż za tym wzgórzem... chyba.\nNiezły arktyczny trening!\nSerce Kenny\'ego biłoby szybciej, gdyby je miał!\nWielka chwila się zbliża!\nSprawdź baterię w aparacie!\nOstatnia prosta!';

  @override
  String get msgVeryClose =>
      'Rozejrzyj się, Kenny jest blisko!\nKenny pewnie już cię widzi!\nCzas zacząć szukać!\nPomarańczowa postać czeka!\nWłaściwie już jesteś na miejscu!\nKenny: \'Tutaj!\'\nWidzisz kamienie?\nŚwięta ziemia jest blisko!\nZbliża się okazja do zdjęcia!\nKenny macha! (No dobra, nie macha, jest z plastiku)\nWypatruj pomarańczowego!\nTajemnica się odsłania!\nPiszesz historię!\nPosąg jest w zasięgu ręki!\nKenny daje popis udawania posągu!\nJuż prawie możesz go dotknąć!';

  @override
  String get msgAlmostThere =>
      'Jesteś TAK BLISKO!\nKenny jest tuż obok!\nJeszcze kilka kroków!\nWidzisz pomarańczowy?!\nLEGENDA JEST BLISKO!\nKenny: \'MMMPH MMPH MMPH!\'\nZwycięstwo tuż-tuż!\nTwoja misja jest prawie ukończona!\n14 kg chwały czeka!\nWidać kamienny krąg?\nKenny tańczy z radości!\nOsiągnięcie prawie odblokowane!\nPrzepowiednia się spełnia!\nPodejście końcowe!\nPrzygotuj się na coś niesamowitego!';

  @override
  String get msgSoClose =>
      'TUTAJ!\nKENNY JEST DOSŁOWNIE TUTAJ!\nODWRÓĆ SIĘ!\nMOŻESZ GO DOTKNĄĆ!\nNADESZŁA TA CHWILA!\nKenny: *podekscytowane plastikowe odgłosy*\nCEL W ZASIĘGU WZROKU!\nCZAS NA TANIEC ZWYCIĘSTWA!\nLEGENDA STOI PRZED TOBĄ!\n14 KG CZYSTEJ SZTUKI!\nZRÓB ZDJĘCIE!\nNAPAWAJ SIĘ CHWAŁĄ!\nZNALEZIONY!\nMISJA ZAKOŃCZONA!\nKENNY JEST ZACHWYCONY!';

  @override
  String get msgYouMadeIt =>
      'JESTEŚ PRAKTYCZNIE NA MIEJSCU!\nPRZYTUL KENNY\'EGO!\nOSIĄGNIĘCIE ODBLOKOWANE: KENNY ZNALEZIONY!\nUDAŁO SIĘ! NAPRAWDĘ SIĘ UDAŁO!\nKenny: \'Mmmph!\' (Witaj!)\nKamienny krąg wita cię!\n14 kg chwały z plastiku ABS!\nOto arktyczny Kenny!\nTo jest ta chwila!\nTajemniczy posąg się odsłania!\nZrób WSZYSTKIE zdjęcia!\nKenny docenia twoje zaangażowanie!\nStatus arktycznej legendy: OSIĄGNIĘTY!\nJesteś teraz częścią tej historii!\nKenny czekał na ciebie!\nTa podróż była tego warta!\nNie zapomnij zrobić zdjęcia!\nKenny: *radosne stłumione dźwięki*\nPielgrzymka zakończona!\nLEGENDARNIE!';
}
